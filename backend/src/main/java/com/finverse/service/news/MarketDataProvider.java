package com.finverse.service.news;

/**
 * Abstraction for market data providers.
 *
 * <p>Free real-time market data (NIFTY, SENSEX, S&P 500 live quotes)
 * requires a paid or credentialed data subscription. This interface
 * exists so a free provider can be plugged in later without changing
 * the service or controller layer.
 *
 * <p>Until a provider is implemented, the news/markets page will
 * display an educational layout with news-based context and clearly
 * label live prices as "Unavailable".
 */
public interface MarketDataProvider {

    /** @return true if this provider can deliver live/near-live quotes. */
    boolean isAvailable();

    /** Human-readable name of this provider. */
    String getName();
}
