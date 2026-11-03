package com.finverse.entity;

/**
 * Classification of a news article's potential impact on markets/investors.
 * Applied conservatively — UNKNOWN is the default when impact is not clear.
 */
public enum NewsImpact {
    POSITIVE,
    NEGATIVE,
    MIXED,
    NEUTRAL,
    UNKNOWN
}
