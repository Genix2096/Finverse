package com.finverse.service.news;

import com.finverse.entity.NewsArticle;
import com.finverse.entity.NewsCategory;
import com.finverse.entity.NewsImpact;
import lombok.extern.slf4j.Slf4j;
import org.springframework.stereotype.Component;
import org.w3c.dom.Document;
import org.w3c.dom.Element;
import org.w3c.dom.NodeList;

import javax.xml.parsers.DocumentBuilder;
import javax.xml.parsers.DocumentBuilderFactory;
import java.io.InputStream;
import java.net.URI;
import java.net.http.HttpClient;
import java.net.http.HttpRequest;
import java.net.http.HttpResponse;
import java.text.SimpleDateFormat;
import java.time.Instant;
import java.util.ArrayList;
import java.util.Date;
import java.util.List;
import java.util.Locale;
import java.util.regex.Pattern;

/**
 * RSS-based news provider using publicly accessible finance RSS feeds.
 *
 * <p>Uses JDK built-in XML parsing (javax.xml) — no additional dependencies.
 * Respects feed rate limits via scheduled sync (see {@link com.finverse.service.NewsScheduler}).
 *
 * <p>Attribution: All articles link back to their original source.
 * Only RSS-provided metadata and excerpts are stored.
 */
@Slf4j
@Component
public class RssNewsProvider implements NewsProvider {

    private static final int CONNECT_TIMEOUT_SECONDS = 10;
    private static final int MAX_ARTICLES_PER_FEED   = 25;
    private static final Pattern SLUG_NON_ALNUM = Pattern.compile("[^a-z0-9]+");
    private static final Pattern SLUG_TRIM      = Pattern.compile("^-+|-+$");
    private static final Pattern HTML_TAG       = Pattern.compile("<[^>]+>");
    private static final Pattern WHITESPACE     = Pattern.compile("\\s+");

    private final NewsCategoryClassifier classifier;

    public RssNewsProvider(NewsCategoryClassifier classifier) {
        this.classifier = classifier;
    }

    // ── RSS Feed Definitions ─────────────────────────────────────────────────

    private record FeedConfig(String url, String sourceName, NewsCategory category) {}

    private static final List<FeedConfig> FEEDS = List.of(
        // Indian Markets
        new FeedConfig(
            "https://economictimes.indiatimes.com/markets/rssfeeds/1977021501.cms",
            "Economic Times", NewsCategory.INDIA_MARKETS),

        // Global Markets (CNBC + ET International)
        new FeedConfig(
            "https://www.cnbc.com/id/10000664/device/rss/rss.html",
            "CNBC", NewsCategory.GLOBAL_MARKETS),
        new FeedConfig(
            "https://www.cnbc.com/id/100727362/device/rss/rss.html",
            "CNBC", NewsCategory.GLOBAL_MARKETS),
        new FeedConfig(
            "https://economictimes.indiatimes.com/markets/us-stocks/rssfeeds/125741244.cms",
            "Economic Times", NewsCategory.GLOBAL_MARKETS),
        new FeedConfig(
            "https://economictimes.indiatimes.com/world/business/rssfeeds/134496792.cms",
            "Economic Times", NewsCategory.GLOBAL_MARKETS),

        // Stocks
        new FeedConfig(
            "https://economictimes.indiatimes.com/markets/stocks/rssfeeds/2146842.cms",
            "Economic Times", NewsCategory.STOCKS),

        // Mutual Funds
        new FeedConfig(
            "https://economictimes.indiatimes.com/mf/mf-news/rssfeeds/1107225967.cms",
            "Economic Times", NewsCategory.MUTUAL_FUNDS),
        new FeedConfig(
            "https://economictimes.indiatimes.com/wealth/mutual-funds/rssfeeds/49995327.cms",
            "Economic Times", NewsCategory.MUTUAL_FUNDS),

        // Banking & Financial Sector
        new FeedConfig(
            "https://economictimes.indiatimes.com/industry/banking/finance/rssfeeds/13358259.cms",
            "Economic Times", NewsCategory.BANKING),

        // Personal Finance & Wealth
        new FeedConfig(
            "https://economictimes.indiatimes.com/wealth/personal-finance-news/rssfeeds/49674901.cms",
            "Economic Times", NewsCategory.PERSONAL_FINANCE),
        new FeedConfig(
            "https://www.livemint.com/rss/money",
            "Mint", NewsCategory.PERSONAL_FINANCE),

        // Tax
        new FeedConfig(
            "https://economictimes.indiatimes.com/wealth/tax/rssfeeds/47119912.cms",
            "Economic Times", NewsCategory.TAX),

        // Macro Economy & Policy
        new FeedConfig(
            "https://economictimes.indiatimes.com/news/economy/rssfeeds/1373380680.cms",
            "Economic Times", NewsCategory.ECONOMY),

        // IPO & FPO
        new FeedConfig(
            "https://economictimes.indiatimes.com/markets/ipos/fpos/rssfeeds/14655708.cms",
            "Economic Times", NewsCategory.IPO),

        // FinTech & Digital Payments
        new FeedConfig(
            "https://economictimes.indiatimes.com/tech/technology/rssfeeds/78570561.cms",
            "Economic Times", NewsCategory.FINTECH),
        new FeedConfig(
            "https://economictimes.indiatimes.com/tech/startups/rssfeeds/78570540.cms",
            "Economic Times", NewsCategory.FINTECH),
        new FeedConfig(
            "https://www.livemint.com/rss/technology",
            "Mint", NewsCategory.FINTECH),

        // Commodities (Gold, Silver, Crude Oil, Agri)
        new FeedConfig(
            "https://economictimes.indiatimes.com/markets/commodities/rssfeeds/1808152121.cms",
            "Economic Times", NewsCategory.COMMODITIES)
    );

    // ── HTTP Client ──────────────────────────────────────────────────────────

    private final HttpClient httpClient = HttpClient.newBuilder()
        .connectTimeout(java.time.Duration.ofSeconds(CONNECT_TIMEOUT_SECONDS))
        .followRedirects(HttpClient.Redirect.NORMAL)
        .build();

    // ── NewsProvider implementation ──────────────────────────────────────────

    @Override
    public String getName() {
        return "RSS/Finance Feeds";
    }

    @Override
    public List<NewsArticle> fetchLatest() {
        List<NewsArticle> allArticles = new ArrayList<>();

        for (FeedConfig feed : FEEDS) {
            try {
                List<NewsArticle> articles = parseFeed(feed);
                allArticles.addAll(articles);
                log.debug("Fetched {} articles from {} [{}]",
                          articles.size(), feed.sourceName(), feed.category());
            } catch (Exception ex) {
                log.warn("Failed to fetch/parse feed {} ({}): {}",
                         feed.url(), feed.sourceName(), ex.getMessage());
            }
        }

        log.info("RSS provider: fetched {} total articles from {} feeds",
                 allArticles.size(), FEEDS.size());
        return allArticles;
    }

    // ── Private parsing logic ────────────────────────────────────────────────

    private List<NewsArticle> parseFeed(FeedConfig feed) throws Exception {
        String xml = fetchXml(feed.url());
        Document doc = parseXml(xml);
        NodeList items = doc.getElementsByTagName("item");

        List<NewsArticle> articles = new ArrayList<>();
        int limit = Math.min(items.getLength(), MAX_ARTICLES_PER_FEED);

        for (int i = 0; i < limit; i++) {
            Element item = (Element) items.item(i);
            try {
                NewsArticle article = mapItem(item, feed);
                if (article != null) {
                    articles.add(article);
                }
            } catch (Exception ex) {
                log.debug("Skipping malformed RSS item: {}", ex.getMessage());
            }
        }

        return articles;
    }

    private String fetchXml(String url) throws Exception {
        HttpRequest request = HttpRequest.newBuilder()
            .uri(URI.create(url))
            .timeout(java.time.Duration.ofSeconds(15))
            .header("User-Agent", "FinVerse/1.0 (+https://finverse.app; educational news reader)")
            .header("Accept", "application/rss+xml, application/xml, text/xml, */*")
            .GET()
            .build();

        HttpResponse<String> response = httpClient.send(request,
            HttpResponse.BodyHandlers.ofString());

        if (response.statusCode() != 200) {
            throw new RuntimeException("HTTP " + response.statusCode() + " for " + url);
        }

        return response.body();
    }

    private Document parseXml(String xml) throws Exception {
        DocumentBuilderFactory factory = DocumentBuilderFactory.newInstance();
        // Disable XXE (security best practice)
        factory.setFeature("http://apache.org/xml/features/disallow-doctype-decl", false);
        factory.setFeature("http://xml.org/sax/features/external-general-entities", false);
        factory.setFeature("http://xml.org/sax/features/external-parameter-entities", false);
        factory.setXIncludeAware(false);
        factory.setExpandEntityReferences(false);

        DocumentBuilder builder = factory.newDocumentBuilder();
        builder.setErrorHandler(null); // suppress stderr XML warnings

        byte[] bytes = xml.getBytes(java.nio.charset.StandardCharsets.UTF_8);
        try (InputStream is = new java.io.ByteArrayInputStream(bytes)) {
            return builder.parse(is);
        }
    }

    private NewsArticle mapItem(Element item, FeedConfig feed) {
        String title       = text(item, "title");
        String link        = text(item, "link");
        String description = text(item, "description");
        String pubDate     = text(item, "pubDate");
        String guid        = text(item, "guid");
        String author      = text(item, "author");

        // Image from media:thumbnail or enclosure
        String imageUrl = mediaUrl(item);

        if (title == null || title.isBlank() || link == null || link.isBlank()) {
            return null;
        }

        // Use guid or link as external ID
        String externalId = guid != null && !guid.isBlank() ? guid : link;
        if (externalId.length() > 500) {
            externalId = externalId.substring(0, 500);
        }

        String cleanDescription = description != null
            ? stripHtml(description) : null;
        if (cleanDescription != null && cleanDescription.length() > 2000) {
            cleanDescription = cleanDescription.substring(0, 2000) + "…";
        }

        String slug = generateSlug(title, externalId);
        NewsCategory category = classifier.classify(title, cleanDescription, link, feed.category());

        return NewsArticle.builder()
            .title(truncate(title, 500))
            .slug(slug)
            .description(cleanDescription)
            .sourceName(feed.sourceName())
            .sourceUrl(link)
            .imageUrl(imageUrl)
            .author(truncate(author, 300))
            .category(category)
            .impact(NewsImpact.UNKNOWN)
            .externalId(externalId)
            .publishedAt(parseDate(pubDate))
            .fetchedAt(Instant.now())
            .published(true)
            .featured(false)
            .build();
    }

    // ── Helpers ──────────────────────────────────────────────────────────────

    private String text(Element parent, String tagName) {
        NodeList nodes = parent.getElementsByTagName(tagName);
        if (nodes.getLength() == 0) return null;
        String text = nodes.item(0).getTextContent();
        return text == null ? null : text.trim();
    }

    private String mediaUrl(Element item) {
        // Try media:thumbnail
        NodeList thumbs = item.getElementsByTagNameNS("*", "thumbnail");
        if (thumbs.getLength() > 0) {
            Element thumb = (Element) thumbs.item(0);
            String url = thumb.getAttribute("url");
            if (url != null && !url.isBlank()) return url;
        }
        // Try enclosure
        NodeList enc = item.getElementsByTagName("enclosure");
        if (enc.getLength() > 0) {
            Element e = (Element) enc.item(0);
            String type = e.getAttribute("type");
            if (type != null && type.startsWith("image/")) {
                return e.getAttribute("url");
            }
        }
        return null;
    }

    private Instant parseDate(String pubDate) {
        if (pubDate == null || pubDate.isBlank()) return Instant.now();
        // RSS date formats
        String[] patterns = {
            "EEE, dd MMM yyyy HH:mm:ss Z",
            "EEE, dd MMM yyyy HH:mm:ss zzz",
            "yyyy-MM-dd'T'HH:mm:ssXXX",
            "yyyy-MM-dd'T'HH:mm:ss'Z'"
        };
        for (String pattern : patterns) {
            try {
                Date d = new SimpleDateFormat(pattern, Locale.ENGLISH).parse(pubDate);
                return d.toInstant();
            } catch (Exception ignored) {}
        }
        return Instant.now();
    }

    private String stripHtml(String html) {
        if (html == null) return null;
        String stripped = HTML_TAG.matcher(html).replaceAll(" ");
        stripped = WHITESPACE.matcher(stripped).replaceAll(" ").trim();
        return stripped;
    }

    private String generateSlug(String title, String fallback) {
        String base = title != null ? title.toLowerCase(Locale.ENGLISH) : fallback;
        String slug = SLUG_NON_ALNUM.matcher(base).replaceAll("-");
        slug = SLUG_TRIM.matcher(slug).replaceAll("");
        if (slug.length() > 200) slug = slug.substring(0, 200);
        // Append a short hash of fallback to ensure uniqueness
        int hash = Math.abs(fallback.hashCode()) % 100000;
        return slug + "-" + hash;
    }

    private String truncate(String s, int maxLen) {
        if (s == null) return null;
        return s.length() > maxLen ? s.substring(0, maxLen) : s;
    }
}
