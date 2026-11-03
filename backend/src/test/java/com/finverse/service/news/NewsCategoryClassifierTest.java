package com.finverse.service.news;

import com.finverse.entity.NewsCategory;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.DisplayName;
import org.junit.jupiter.api.Test;

import static org.junit.jupiter.api.Assertions.assertEquals;

class NewsCategoryClassifierTest {

    private NewsCategoryClassifier classifier;

    @BeforeEach
    void setUp() {
        classifier = new NewsCategoryClassifier();
    }

    @Test
    @DisplayName("Classifies IPO articles correctly")
    void testIpoClassification() {
        assertEquals(NewsCategory.IPO, classifier.classify(
            "Hyundai Motor India IPO opens for subscription: Check GMP, price band, issue size",
            "The initial public offering will remain open for three days until Thursday.",
            "https://economictimes.indiatimes.com/markets/ipos/articleshow/123.cms",
            NewsCategory.STOCKS
        ));

        assertEquals(NewsCategory.IPO, classifier.classify(
            "Swiggy IPO allotment status finalized: Here is how to check via BSE or Link Intime",
            "Swiggy's issue was subscribed 3.59 times on the final day.",
            "https://economictimes.indiatimes.com/news/123.cms",
            NewsCategory.INDIA_MARKETS
        ));
    }

    @Test
    @DisplayName("Classifies Tax articles correctly")
    void testTaxClassification() {
        assertEquals(NewsCategory.TAX, classifier.classify(
            "Income Tax filing deadline: How to claim deductions under Section 80C and 80D",
            "Taxpayers filing ITR should review capital gains tax and TDS details carefully.",
            "https://economictimes.indiatimes.com/wealth/tax/123.cms",
            NewsCategory.PERSONAL_FINANCE
        ));

        assertEquals(NewsCategory.TAX, classifier.classify(
            "LTCG tax relief expected in upcoming Union Budget for long-term equity investors",
            "CBDT considers revisions to capital gains tax framework.",
            "https://economictimes.indiatimes.com/markets/123.cms",
            NewsCategory.INDIA_MARKETS
        ));
    }

    @Test
    @DisplayName("Classifies Mutual Funds articles correctly")
    void testMutualFundsClassification() {
        assertEquals(NewsCategory.MUTUAL_FUNDS, classifier.classify(
            "Best smallcap mutual funds delivering over 25% CAGR in last 5 years: AMFI data",
            "Monthly SIP inflows into equity mutual fund schemes crossed Rs 25,000 crore.",
            "https://economictimes.indiatimes.com/mf/123.cms",
            NewsCategory.STOCKS
        ));
    }

    @Test
    @DisplayName("Classifies Banking articles correctly")
    void testBankingClassification() {
        assertEquals(NewsCategory.BANKING, classifier.classify(
            "RBI MPC Meeting: Repo rate kept unchanged at 6.5% as inflation remains elevated",
            "Governor Shaktikanta Das announced the monetary policy committee resolution.",
            "https://economictimes.indiatimes.com/news/123.cms",
            NewsCategory.ECONOMY
        ));

        assertEquals(NewsCategory.BANKING, classifier.classify(
            "State Bank of India Q2 net profit jumps 28% YoY as gross NPA drops to multi-year low",
            "PSU bank reports strong net interest margin and robust credit growth.",
            "https://economictimes.indiatimes.com/markets/stocks/123.cms",
            NewsCategory.STOCKS
        ));
    }

    @Test
    @DisplayName("Classifies Global Markets articles correctly")
    void testGlobalMarketsClassification() {
        assertEquals(NewsCategory.GLOBAL_MARKETS, classifier.classify(
            "Wall Street opens higher as Fed rate cut expectations build; S&P 500 up 0.8%",
            "Nasdaq and Dow Jones gain on softer US inflation data.",
            "https://www.cnbc.com/markets/123.html",
            NewsCategory.INDIA_MARKETS
        ));

        assertEquals(NewsCategory.GLOBAL_MARKETS, classifier.classify(
            "Asian markets mixed as Nikkei retreats and Hang Seng rallies on China stimulus",
            "Global cues remain cautious ahead of European Central Bank policy announcement.",
            "https://economictimes.indiatimes.com/markets/us-stocks/123.cms",
            NewsCategory.INDIA_MARKETS
        ));
    }

    @Test
    @DisplayName("Classifies Commodities articles correctly")
    void testCommoditiesClassification() {
        assertEquals(NewsCategory.COMMODITIES, classifier.classify(
            "Gold price today: 24k gold touches fresh high on MCX amid geopolitical tensions",
            "Bullion and silver rate surge as crude oil trades near $80 a barrel.",
            "https://economictimes.indiatimes.com/markets/123.cms",
            NewsCategory.PERSONAL_FINANCE
        ));
    }

    @Test
    @DisplayName("Classifies FinTech articles correctly")
    void testFintechClassification() {
        assertEquals(NewsCategory.FINTECH, classifier.classify(
            "UPI transactions hit record 16 billion in October: NPCI data reveals",
            "Digital payments and fintech platforms PhonePe and Google Pay lead market share.",
            "https://economictimes.indiatimes.com/tech/123.cms",
            NewsCategory.ECONOMY
        ));
    }

    @Test
    @DisplayName("Classifies Economy articles correctly")
    void testEconomyClassification() {
        assertEquals(NewsCategory.ECONOMY, classifier.classify(
            "India's GDP growth projected at 7.0% for FY27: IMF raises forecast",
            "Macroeconomic resilience and lower fiscal deficit boost economic outlook.",
            "https://economictimes.indiatimes.com/news/economy/123.cms",
            NewsCategory.INDIA_MARKETS
        ));
    }

    @Test
    @DisplayName("Classifies Personal Finance articles correctly")
    void testPersonalFinanceClassification() {
        assertEquals(NewsCategory.PERSONAL_FINANCE, classifier.classify(
            "PPF vs NPS vs EPF: Where should you invest for retirement to maximize tax-free wealth?",
            "Comparing fixed deposit rates with long-term savings schemes for salaried individuals.",
            "https://economictimes.indiatimes.com/wealth/123.cms",
            NewsCategory.ECONOMY
        ));
    }

    @Test
    @DisplayName("Classifies Stocks articles correctly")
    void testStocksClassification() {
        assertEquals(NewsCategory.STOCKS, classifier.classify(
            "Tata Motors share price target upgraded by brokerages following strong JLR demand",
            "Auto major reports stellar quarterly results with quarterly net profit rises 74%.",
            "https://economictimes.indiatimes.com/markets/stocks/123.cms",
            NewsCategory.INDIA_MARKETS
        ));
    }

    @Test
    @DisplayName("Falls back to feed category when no specific rules trigger")
    void testFallbackToFeedCategory() {
        assertEquals(NewsCategory.INDIA_MARKETS, classifier.classify(
            "Nifty and Sensex trade flat in choppy session as foreign institutional investors sell",
            "Domestic equities witness range-bound trade.",
            "https://economictimes.indiatimes.com/markets/123.cms",
            NewsCategory.INDIA_MARKETS
        ));
    }
}
