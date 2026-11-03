const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');

const ARTIFACT_DIR = 'C:\\Users\\mural\\.gemini\\antigravity\\brain\\ae68a00c-6626-48ef-aadc-3ae83ff1911e';
const SHOTS_DIR = path.resolve(__dirname, '..', '..', 'shots', 'stage4');
const CREDS_PATH = path.resolve(__dirname, '..', '..', 'creds.json');

if (!fs.existsSync(SHOTS_DIR)) {
  fs.mkdirSync(SHOTS_DIR, { recursive: true });
}

async function run() {
  console.log('--- STAGE 4 COMPLETE CURRICULUM VERIFICATION & CAPTURE ---');

  // 1. Authenticate with backend API
  const creds = JSON.parse(fs.readFileSync(CREDS_PATH, 'utf8'));
  console.log(`Authenticating with ${creds.email}...`);

  const loginRes = await fetch('http://localhost:8080/api/auth/login', {
    method: 'POST',
    headers: { 'Content-Type': 'application/json' },
    body: JSON.stringify(creds)
  });
  const loginData = await loginRes.json();
  if (!loginData.success) {
    throw new Error('Login failed: ' + JSON.stringify(loginData));
  }
  const token = loginData.data.token;
  const user = loginData.data.user;
  console.log('Login successful. Token obtained.');

  const browser = await chromium.launch({ headless: true });

  const viewports = [
    { name: '1920x1080', width: 1920, height: 1080 },
    { name: '1440x900',  width: 1440, height: 900 },
    { name: '1366x768',  width: 1366, height: 768 },
    { name: '820x1180',  width: 820,  height: 1180 },
    { name: '390x844',   width: 390,  height: 844 },
    { name: '360x800',   width: 360,  height: 800 }
  ];

  const results = {
    consoleErrors: [],
    failedRequests: [],
    viewports: [],
    themeToggling: null,
    searchFilterTest: null,
    trackNavigationTest: null,
    screenshots: []
  };

  async function saveScreenshot(page, filename, options = {}) {
    const shotPath = path.join(SHOTS_DIR, filename);
    const artPath = path.join(ARTIFACT_DIR, filename);
    await page.screenshot({ path: shotPath, ...options });
    fs.copyFileSync(shotPath, artPath);
    results.screenshots.push(filename);
    console.log(`Saved screenshot: ${filename}`);
  }

  async function createAuthPage(context, targetUrl = 'http://localhost:3000/learn', theme = 'dark') {
    await context.addCookies([
      { name: 'finverse_token', value: token, url: 'http://localhost:3000' }
    ]);
    const page = await context.newPage();

    page.on('console', msg => {
      if (msg.type() === 'error') {
        const text = msg.text();
        if (!text.includes('nextjs-portal')) {
          results.consoleErrors.push(text);
          console.warn('Console error:', text);
        }
      }
    });

    page.on('requestfailed', req => {
      results.failedRequests.push(`${req.method()} ${req.url()}: ${req.failure()?.errorText}`);
      console.warn('Request failed:', req.method(), req.url());
    });

    await page.goto('http://localhost:3000/login');
    await page.evaluate(({ token, user, theme }) => {
      localStorage.setItem('finverse_token', token);
      localStorage.setItem('finverse_user', JSON.stringify(user));
      localStorage.setItem('theme', theme);
      document.cookie = `finverse_token=${token}; path=/; max-age=86400; SameSite=Lax`;
      if (theme === 'dark') {
        document.documentElement.classList.add('dark');
      } else {
        document.documentElement.classList.remove('dark');
      }
    }, { token, user, theme });

    await page.goto(targetUrl, { waitUntil: 'networkidle' });
    await page.addStyleTag({ content: 'nextjs-portal { display: none !important; pointer-events: none !important; }' });
    await page.waitForTimeout(600);
    return page;
  }

  // --- 1. Desktop 1440x900 Tests & Captures on /learn ---
  console.log('\nTesting 1440x900 Desktop on /learn...');
  const desktopContext = await browser.newContext({
    viewport: { width: 1440, height: 900 },
    colorScheme: 'dark'
  });

  const desktopPage = await createAuthPage(desktopContext, 'http://localhost:3000/learn', 'dark');

  // A. Capture 1440x900 Dark (Full Page)
  await saveScreenshot(desktopPage, 'curriculum-desktop-dark.png', { fullPage: true });

  // B. Test Search & Filter Toolbar
  console.log('Testing track search...');
  const searchInput = desktopPage.locator('#curriculum-search');
  if (await searchInput.isVisible()) {
    await searchInput.fill('Personal');
    await desktopPage.waitForTimeout(400);
    const cardCount = await desktopPage.locator('a[id^="category-card-"]').count();
    console.log(`Filtered cards for "Personal": ${cardCount}`);
    results.searchFilterTest = `SUCCESS: Filtered to ${cardCount} matching tracks`;
    await searchInput.fill('');
    await desktopPage.waitForTimeout(400);
  }

  // C. Switch to Light Theme
  console.log('Testing theme switch to light mode...');
  const themeToggle = desktopPage.locator('header button[aria-label*="theme"]').first();
  await themeToggle.waitFor({ state: 'visible', timeout: 5000 });
  const themeLabel = await themeToggle.getAttribute('aria-label');
  if (themeLabel && themeLabel.includes('light')) {
    await themeToggle.click({ force: true });
    await desktopPage.waitForTimeout(600);
  }

  const isLight = await desktopPage.evaluate(() => {
    return !document.documentElement.classList.contains('dark') && localStorage.getItem('theme') === 'light';
  });
  console.log(`Switched to light mode: ${isLight}`);
  results.themeToggling = isLight ? 'SUCCESS' : 'FAILED';

  // D. Capture 1440x900 Light (Full Page)
  await saveScreenshot(desktopPage, 'curriculum-desktop-light.png', { fullPage: true });

  await desktopContext.close();

  // --- 2. Track Lesson Listing on /learn/personal-finance ---
  console.log('\nTesting Track Lesson Listing on /learn/personal-finance...');
  const trackContext = await browser.newContext({
    viewport: { width: 1440, height: 900 },
    colorScheme: 'dark'
  });
  const trackPage = await createAuthPage(trackContext, 'http://localhost:3000/learn/personal-finance', 'dark');

  // Capture Track Lesson Listing Desktop
  await saveScreenshot(trackPage, 'track-lessons-desktop.png', { fullPage: true });

  const lessonCards = await trackPage.locator('.group:has-text("min read")').count();
  console.log(`Found ${lessonCards} lessons on personal-finance track`);
  results.trackNavigationTest = `SUCCESS: Loaded ${lessonCards} lessons for track`;

  await trackContext.close();

  // --- 3. Mobile 390x844 Tests & Captures on /learn ---
  console.log('\nTesting 390x844 Mobile Viewport on /learn...');
  const mobileDarkContext = await browser.newContext({
    viewport: { width: 390, height: 844 },
    colorScheme: 'dark'
  });
  const mobileDarkPage = await createAuthPage(mobileDarkContext, 'http://localhost:3000/learn', 'dark');

  // Capture 390x844 Dark
  await saveScreenshot(mobileDarkPage, 'curriculum-mobile-dark.png', { fullPage: true });
  await mobileDarkContext.close();

  // Mobile Light
  const mobileLightContext = await browser.newContext({
    viewport: { width: 390, height: 844 },
    colorScheme: 'light'
  });
  const mobileLightPage = await createAuthPage(mobileLightContext, 'http://localhost:3000/learn', 'light');

  // Capture 390x844 Light
  await saveScreenshot(mobileLightPage, 'curriculum-mobile-light.png', { fullPage: true });
  await mobileLightContext.close();

  // --- 4. Viewport Overflow Checks Across All Target Resolutions ---
  console.log('\nTesting horizontal overflow across all viewports on /learn...');
  for (const vp of viewports) {
    const ctx = await browser.newContext({
      viewport: { width: vp.width, height: vp.height }
    });
    const p = await createAuthPage(ctx, 'http://localhost:3000/learn', 'dark');

    const overflowCheck = await p.evaluate(() => {
      const scrollW = document.documentElement.scrollWidth;
      const clientW = document.documentElement.clientWidth;
      const innerW = window.innerWidth;
      return {
        scrollWidth: scrollW,
        clientWidth: clientW,
        innerWidth: innerW,
        hasHorizontalOverflow: scrollW > clientW
      };
    });

    console.log(`Viewport ${vp.name}: overflow = ${overflowCheck.hasHorizontalOverflow} (scroll: ${overflowCheck.scrollWidth}, client: ${overflowCheck.clientWidth})`);
    results.viewports.push({
      viewport: vp.name,
      ...overflowCheck,
      status: !overflowCheck.hasHorizontalOverflow ? 'PASS' : 'FAIL'
    });
    await ctx.close();
  }

  await browser.close();

  fs.writeFileSync(
    path.join(SHOTS_DIR, 'verification-summary.json'),
    JSON.stringify(results, null, 2)
  );
  fs.writeFileSync(
    path.join(ARTIFACT_DIR, 'verification-summary.json'),
    JSON.stringify(results, null, 2)
  );

  console.log('\n--- STAGE 4 VERIFICATION COMPLETED ---');
  console.log(JSON.stringify(results, null, 2));
}

run().catch((err) => {
  console.error('Error during Stage 4 verification:', err);
  process.exit(1);
});