package com.finverse.service.news;

import com.finverse.entity.NewsCategory;
import org.springframework.stereotype.Component;

import java.util.Locale;
import java.util.regex.Pattern;

/**
 * Intelligent, conservative rule-based category classifier for news articles.
 *
 * <p>Uses title, description, source URL, and default feed hints to assign
 * articles to the most specific and accurate {@link NewsCategory}.
 * Highly specific categories (e.g. IPO, TAX, BANKING, MUTUAL_FUNDS, COMMODITIES,
 * FINTECH, GLOBAL_MARKETS) take priority over generic categories (STOCKS, INDIA_MARKETS, ECONOMY).
 */
@Component
public class NewsCategoryClassifier {

    // ── Pre-compiled classification patterns (case-insensitive) ──────────────

    // IPO: launches, subscriptions, allotments, listings, GMP
    private static final Pattern IPO_PATTERN = Pattern.compile(
        "\\b(ipo|ipos|fpo|initial public offering|gmp|grey market premium|allotment status|" +
        "anchor investor|listing gain|bidding closes|issue opens|subscribed \\d|drhp|" +
        "red herring prospectus|ipo price band|to list on bse|to list on nse|ipo listing|" +
        "upcoming ipo|mainboard ipo|sme ipo)\\b",
        Pattern.CASE_INSENSITIVE);

    // TAX: Income tax, ITR, LTCG, STCG, TDS, 80C, capital gains tax
    private static final Pattern TAX_PATTERN = Pattern.compile(
        "\\b(income tax|itr|tax slab|capital gains tax|ltcg|stcg|tax rebate|tax deduction|" +
        "tax exemption|section 80c|cbdt|advance tax|tds|tax filing|tax return|form 16|" +
        "gst council|gst rate|tax audit|direct tax|indirect tax|income-tax|tax department)\\b",
        Pattern.CASE_INSENSITIVE);

    // MUTUAL FUNDS: schemes, SIP, AMFI, NAV, ELSS, fund managers
    private static final Pattern MF_PATTERN = Pattern.compile(
        "\\b(mutual fund|mutual funds|sip|amfi|nav|elss|index fund|debt fund|equity fund|" +
        "smallcap fund|midcap fund|largecap fund|flexi cap|hybrid fund|fund manager|" +
        "fund house|asset management company|amc|systematic investment plan|nfo|new fund offer)\\b",
        Pattern.CASE_INSENSITIVE);

    // BANKING: RBI, repo rate, banks, monetary policy, NPAs
    private static final Pattern BANKING_PATTERN = Pattern.compile(
        "\\b(rbi|reserve bank of india|repo rate|reverse repo|monetary policy committee|mpc|" +
        "banking sector|psu bank|public sector bank|hdfc bank|icici bank|state bank of india|sbi|" +
        "axis bank|kotak mahindra|punjab national bank|bank of baroda|canara bank|bad loans|npa|" +
        "gross npa|crr|slr|casa ratio|bank deposits|bank lending|banking regulations|bank merger|" +
        "shaktikanta das)\\b",
        Pattern.CASE_INSENSITIVE);

    // FINTECH: digital payments, UPI, neobanks, payment aggregators
    private static final Pattern FINTECH_PATTERN = Pattern.compile(
        "\\b(fintech|upi|npci|paytm|phonepe|google pay|bhim|digital payments|neobank|" +
        "digital rupee|cbdc|razorpay|cred|zerodha|groww|digital lending|p2p lending|" +
        "payment gateway|soundbox|pos terminal|open banking|account aggregator)\\b",
        Pattern.CASE_INSENSITIVE);

    // COMMODITIES: Gold, silver, crude oil, brent, MCX, natural gas
    private static final Pattern COMMODITIES_PATTERN = Pattern.compile(
        "\\b(gold price|silver price|gold rate|silver rate|24k gold|22k gold|bullion|" +
        "crude oil|brent crude|wti crude|mcx|ncdex|precious metals|commodity market|" +
        "natural gas price|copper price|opec|opec\\+|crude prices|oil prices)\\b",
        Pattern.CASE_INSENSITIVE);

    // GLOBAL MARKETS: Wall Street, Fed, S&P 500, Nasdaq, Dow, Asian/European bourses
    private static final Pattern GLOBAL_MARKETS_PATTERN = Pattern.compile(
        "\\b(federal reserve|fed rate|jerome powell|wall street|s&p 500|nasdaq|dow jones|" +
        "treasury yield|us inflation|us economy|european central bank|ecb|bank of england|" +
        "nikkei|hang seng|shanghai composite|ftse|dax|asian markets|global stocks|us stocks|" +
        "us markets|world stocks|global cues|us midterm|german bond|yield curve)\\b",
        Pattern.CASE_INSENSITIVE);

    // PERSONAL FINANCE: savings, FD, EPF, PPF, NPS, loans, insurance, CIBIL
    private static final Pattern PERSONAL_FINANCE_PATTERN = Pattern.compile(
        "\\b(personal finance|savings account|fixed deposit|fd rate|recurring deposit|" +
        "epf|epfo|ppf|nps|provident fund|gratuity|credit score|cibil|credit card|" +
        "home loan|personal loan|car loan|health insurance|term insurance|life insurance|" +
        "emergency fund|retirement planning|pension scheme)\\b",
        Pattern.CASE_INSENSITIVE);

    // ECONOMY: Macro GDP, fiscal deficit, inflation rate, trade deficit, budget
    private static final Pattern ECONOMY_PATTERN = Pattern.compile(
        "\\b(gdp growth|fiscal deficit|cpi inflation|wpi inflation|retail inflation|" +
        "trade deficit|current account deficit|macroeconomic|imf|world bank|union budget|" +
        "economic growth|industrial production|iip|foreign exchange reserves|forex reserves|" +
        "rupee depreciat|rupee appreciat|disinvestment)\\b",
        Pattern.CASE_INSENSITIVE);

    // STOCKS: company results, earnings, dividends, individual shares
    private static final Pattern STOCKS_PATTERN = Pattern.compile(
        "\\b(share price|target price|buy rating|quarterly results|q1 results|q2 results|" +
        "q3 results|q4 results|net profit rises|net profit falls|ebitda|dividend yield|" +
        "bonus shares|stock split|market cap|top gainers|top losers|bse-listed|nse-listed|" +
        "smallcap stocks|midcap stocks|largecap stocks|multibagger)\\b",
        Pattern.CASE_INSENSITIVE);

    /**
     * Classifies an article into a NewsCategory using article text and feed context.
     *
     * @param title Article title
     * @param description Article description or excerpt
     * @param sourceUrl Article source URL
     * @param feedCategory Default category associated with the source feed
     * @return Best matched NewsCategory
     */
    public NewsCategory classify(String title, String description, String sourceUrl, NewsCategory feedCategory) {
        String combined = ((title != null ? title : "") + " " + (description != null ? description : ""))
                .toLowerCase(Locale.ENGLISH);

        String url = sourceUrl != null ? sourceUrl.toLowerCase(Locale.ENGLISH) : "";

        // Check if URL indicates specific category
        if (url.contains("/ipos/") || url.contains("/ipo/")) {
            return NewsCategory.IPO;
        }
        if (url.contains("/tax/") || url.contains("/wealth/tax")) {
            return NewsCategory.TAX;
        }
        if (url.contains("/mf/") || url.contains("/mutual-funds/")) {
            return NewsCategory.MUTUAL_FUNDS;
        }
        if (url.contains("/banking/") || url.contains("/industry/banking")) {
            return NewsCategory.BANKING;
        }
        if (url.contains("/commodities/")) {
            return NewsCategory.COMMODITIES;
        }
        if (url.contains("/us-stocks/") || url.contains("cnbc.com") || url.contains("/world/business")) {
            return NewsCategory.GLOBAL_MARKETS;
        }

        // 1. High-priority specific classifications
        if (IPO_PATTERN.matcher(combined).find()) {
            return NewsCategory.IPO;
        }

        if (TAX_PATTERN.matcher(combined).find()) {
            return NewsCategory.TAX;
        }

        if (MF_PATTERN.matcher(combined).find()) {
            return NewsCategory.MUTUAL_FUNDS;
        }

        if (BANKING_PATTERN.matcher(combined).find()) {
            return NewsCategory.BANKING;
        }

        if (COMMODITIES_PATTERN.matcher(combined).find()) {
            return NewsCategory.COMMODITIES;
        }

        if (FINTECH_PATTERN.matcher(combined).find()) {
            return NewsCategory.FINTECH;
        }

        if (GLOBAL_MARKETS_PATTERN.matcher(combined).find()) {
            return NewsCategory.GLOBAL_MARKETS;
        }

        // 2. Medium-priority classifications
        if (PERSONAL_FINANCE_PATTERN.matcher(combined).find()) {
            return NewsCategory.PERSONAL_FINANCE;
        }

        if (ECONOMY_PATTERN.matcher(combined).find()) {
            return NewsCategory.ECONOMY;
        }

        if (STOCKS_PATTERN.matcher(combined).find()) {
            return NewsCategory.STOCKS;
        }

        // 3. Fall back to feed's default category if provided, or default to ECONOMY
        return feedCategory != null ? feedCategory : NewsCategory.ECONOMY;
    }
}
