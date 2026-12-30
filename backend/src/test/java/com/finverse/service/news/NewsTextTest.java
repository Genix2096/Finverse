package com.finverse.service.news;

import org.junit.jupiter.api.Test;
import org.junit.jupiter.params.ParameterizedTest;
import org.junit.jupiter.params.provider.CsvSource;

import static org.assertj.core.api.Assertions.assertThat;

class NewsTextTest {

    @ParameterizedTest
    @CsvSource(delimiter = '|', value = {
        "Banks&amp;nbsp;rise       | Banks rise",
        "S&amp;amp;P 500           | S&P 500",
        "M&M &amp; Tata            | M&M & Tata",
        "RBI&#39;s and SEBI&apos;s | RBI's and SEBI's",
        "&lt;p&gt;Gold &lt;b&gt;falls&lt;/b&gt;&lt;/p&gt; | Gold falls",
        "<a href='x'>Read</a>   more | Read more",
        "Up 5% to &#8377;100      | Up 5% to ₹100",
        "Gold &lt; 70,000, oil > 80 | Gold < 70,000, oil > 80",
        "Plain text               | Plain text"
    })
    void plain_readsTheWayPeopleDo(String html, String expected) {
        assertThat(NewsText.plain(html)).isEqualTo(expected);
    }

    @Test
    void plain_ofNothing_isNothing() {
        assertThat(NewsText.plain(null)).isNull();
        assertThat(NewsText.plain("&nbsp;")).isEmpty();
    }
}
