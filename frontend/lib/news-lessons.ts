// Static map from news topics to FinVerse lessons, so articles can show related
// lessons without extra API calls. Slugs are "<category>/<lesson>".
// Keep this out of "use client" files: the article page is a server component and
// cannot read plain values exported from a client module.
export const NEWS_TOPIC_LESSON_MAP: Record<string, Array<{ slug: string; title: string; category: string }>> = {
  INDIA_MARKETS: [
    { slug: "stocks/getting-started-with-stock-market-investing", title: "Getting Started with Stock Market Investing", category: "Stocks" },
    { slug: "investing-basics/rupee-cost-averaging-vs-market-timing", title: "Rupee-Cost Averaging vs Market Timing", category: "Investing Basics" },
  ],
  GLOBAL_MARKETS: [
    { slug: "etfs/gold-etfs-international-etfs-and-smart-beta", title: "Gold, International and Smart-Beta ETFs", category: "ETFs" },
    { slug: "stocks/diversification-portfolio-construction-india", title: "Diversification and Portfolio Construction", category: "Stocks" },
  ],
  STOCKS: [
    { slug: "stocks/fundamental-analysis-read-company-financial-health", title: "Fundamental Analysis", category: "Stocks" },
    { slug: "stocks/valuation-ratios-pe-pb-roe-and-roce", title: "Valuation Ratios: P/E, P/B, ROE, and ROCE", category: "Stocks" },
  ],
  MUTUAL_FUNDS: [
    { slug: "mutual-funds/mutual-funds-explained-sip-to-returns", title: "Mutual Funds Explained: From SIP to Returns", category: "Mutual Funds" },
    { slug: "mutual-funds/step-up-sip-stp-and-swp-strategies", title: "Step-Up SIP, STP, and SWP", category: "Mutual Funds" },
  ],
  BANKING: [
    { slug: "banking/understanding-bank-accounts-interest-rates", title: "Understanding Bank Accounts and Interest Rates", category: "Banking" },
    { slug: "banking/rbi-monetary-policy-repo-rate-and-crr", title: "RBI Monetary Policy Explained", category: "Banking" },
  ],
  PERSONAL_FINANCE: [
    { slug: "budgeting/how-to-build-a-budget-that-works", title: "How to Build a Budget That Works", category: "Budgeting" },
    { slug: "emergency-fund/building-your-emergency-fund", title: "Building Your Emergency Fund", category: "Emergency Fund" },
  ],
  TAX: [
    { slug: "taxation/income-tax-basics-understand-before-you-file", title: "Income Tax Basics", category: "Taxation" },
    { slug: "mutual-funds/elss-funds-tax-saving-wealth-building", title: "ELSS Funds: Tax Saving", category: "Mutual Funds" },
  ],
  ECONOMY: [
    { slug: "personal-finance/managing-inflation-and-purchasing-power", title: "Managing Inflation and Purchasing Power", category: "Personal Finance" },
    { slug: "banking/rbi-monetary-policy-repo-rate-and-crr", title: "RBI Monetary Policy Explained", category: "Banking" },
  ],
  IPO: [
    { slug: "stocks/fundamental-analysis-read-company-financial-health", title: "Fundamental Analysis", category: "Stocks" },
    { slug: "stocks/valuation-ratios-pe-pb-roe-and-roce", title: "Valuation Ratios: P/E, P/B, ROE, and ROCE", category: "Stocks" },
  ],
  FINTECH: [
    { slug: "banking/upi-neft-rtgs-imps-which-to-use", title: "UPI, NEFT, RTGS, IMPS: Which to Use?", category: "Banking" },
  ],
  COMMODITIES: [
    { slug: "etfs/gold-etfs-sovereign-gold-bonds", title: "Gold ETFs and Sovereign Gold Bonds", category: "ETFs" },
    { slug: "bonds/sovereign-gold-bonds-and-tax-free-bonds", title: "Sovereign Gold Bonds and Tax-Free Bonds", category: "Bonds" },
  ],
};
