package com.finverse.service.news;

import org.springframework.web.util.HtmlUtils;

import java.util.regex.Pattern;

/** Turns the HTML in news feeds into plain text. */
public final class NewsText {

    private static final Pattern HTML_TAG   = Pattern.compile("</?[a-zA-Z!][^>]*>");
    private static final Pattern WHITESPACE = Pattern.compile("[\\s\\u00A0]+");
    /** Some feeds escape their text twice, as in "&amp;amp;nbsp;". */
    private static final int     MAX_ESCAPES = 3;

    private NewsText() {}

    public static String plain(String html) {
        if (html == null) return null;
        String text = html;
        for (int i = 0; i < MAX_ESCAPES && text.contains("&"); i++) {
            // HtmlUtils only knows the HTML 4 names, and &apos; is newer
            text = HtmlUtils.htmlUnescape(text.replace("&apos;", "'"));
        }
        text = HTML_TAG.matcher(text).replaceAll(" ");
        return WHITESPACE.matcher(text).replaceAll(" ").trim();
    }
}
