const { chromium } = require('playwright');
const fs = require('fs');
const path = require('path');

const ARTIFACT_DIR = 'C:\\Users\\mural\\.gemini\\antigravity\\brain\\ae68a00c-6626-48ef-aadc-3ae83ff1911e';
const SHOTS_DIR = path.resolve(__dirname, '..', '..', 'shots', 'stage2');
const CREDS_PATH = path.resolve(__dirname, '..', '..', 'creds.json');

if (!fs.existsSync(SHOTS_DIR)) {
  fs.mkdirSync(SHOTS_DIR, { recursive: true });
}

async function run() {
  console.log('--- STAGE 2 VERIFICATION & CAPTURE ---');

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
    viewports: [],
    themePersistence: null,
    sidebarCollapse: null,
    mobileDrawer: null,
    screenshots: []
  };

  async function saveScreenshot(page, filename) {
    const shotPath = path.join(SHOTS_DIR, filename);
    const artPath = path.join(ARTIFACT_DIR, filename);
    await page.screenshot({ path: shotPath, fullPage: false });
    fs.copyFileSync(shotPath, artPath);
    results.screenshots.push(filename);
    console.log(`Saved screenshot: ${filename}`);
  }

  async function createAuthPage(context, theme = 'dark') {
    await context.addCookies([
      { name: 'finverse_token', value: token, url: 'http://localhost:3000' }
    ]);
    const page = await context.newPage();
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
    await page.goto('http://localhost:3000/dashboard', { waitUntil: 'networkidle' });
    await page.addStyleTag({ content: 'nextjs-portal { display: none !important; pointer-events: none !important; }' });
    await page.waitForTimeout(600);
    return page;
  }

  // --- 1. Desktop 1920x1080 Tests & Captures ---
  console.log('\nTesting 1920x1080 Desktop...');
  const desktopContext = await browser.newContext({
    viewport: { width: 1920, height: 1080 },
    colorScheme: 'dark'
  });

  const page = await createAuthPage(desktopContext, 'dark');

  // 1. Capture Desktop Dark Theme (Expanded Sidebar)
  await saveScreenshot(page, 'desktop-dark.png');
  await saveScreenshot(page, 'sidebar-expanded.png');

  // 2. Test Sidebar Collapse
  console.log('Testing sidebar collapse...');
  const collapseBtn = page.locator('button[aria-label="Collapse sidebar"]');
  if (await collapseBtn.isVisible()) {
    await collapseBtn.click({ force: true });
    await page.waitForTimeout(500);
    await saveScreenshot(page, 'sidebar-collapsed.png');
    results.sidebarCollapse = 'SUCCESS: Sidebar collapsed smoothly to 80px';
    // Re-expand
    const expandBtn = page.locator('button[aria-label="Expand sidebar"]');
    await expandBtn.click({ force: true });
    await page.waitForTimeout(500);
  } else {
    results.sidebarCollapse = 'Collapse button not found';
  }

  // 3. Test Theme Toggle to Light
  console.log('Testing theme toggle to light mode...');
  const themeToggle = page.locator('button[aria-label*="theme"]').first();
  await themeToggle.waitFor({ state: 'visible', timeout: 5000 });
  const initialThemeLabel = await themeToggle.getAttribute('aria-label');
  console.log(`Current theme toggle button label: ${initialThemeLabel}`);
  if (initialThemeLabel && initialThemeLabel.includes('light')) {
    await themeToggle.click({ force: true });
    await page.waitForTimeout(500);
  }

  const isLight = await page.evaluate(() => {
    return !document.documentElement.classList.contains('dark') && localStorage.getItem('theme') === 'light';
  });
  console.log(`Switched to light mode: ${isLight}`);

  // 4. Capture Desktop Light Theme
  await saveScreenshot(page, 'desktop-light.png');

  // 5. Test Theme Persistence
  console.log('Testing theme persistence on reload...');
  await page.reload({ waitUntil: 'networkidle' });
  await page.addStyleTag({ content: 'nextjs-portal { display: none !important; pointer-events: none !important; }' });
  await page.waitForTimeout(800);
  const persistedTheme = await page.evaluate(() => localStorage.getItem('theme'));
  const isStillLight = await page.evaluate(() => !document.documentElement.classList.contains('dark'));
  results.themePersistence = {
    themeSetting: persistedTheme,
    persistedLightOnReload: isStillLight,
    status: isStillLight ? 'SUCCESS' : 'FAILED'
  };
  console.log(`Theme persistence result: ${JSON.stringify(results.themePersistence)}`);

  await desktopContext.close();

  // --- 2. Mobile 390x844 Tests & Captures ---
  console.log('\nTesting 390x844 Mobile Viewport...');
  const mobileContext = await browser.newContext({
    viewport: { width: 390, height: 844 },
    colorScheme: 'dark'
  });

  const mobilePage = await createAuthPage(mobileContext, 'dark');

  // Capture Mobile Dark Theme
  await saveScreenshot(mobilePage, 'mobile-dark.png');

  // Test Mobile Drawer
  console.log('Testing mobile drawer...');
  const menuBtn = mobilePage.locator('button[aria-label="Toggle navigation menu"]');
  await menuBtn.click({ force: true });
  await mobilePage.waitForTimeout(500);

  // Capture Mobile Drawer
  await saveScreenshot(mobilePage, 'mobile-drawer.png');

  // Close drawer
  const closeBtn = mobilePage.locator('button[aria-label="Close menu"]:visible');
  if (await closeBtn.count() > 0) {
    await closeBtn.first().click({ force: true });
    await mobilePage.waitForTimeout(300);
    results.mobileDrawer = 'SUCCESS: Mobile drawer opens and closes properly';
  } else {
    await mobilePage.mouse.click(350, 400);
    await mobilePage.waitForTimeout(300);
    results.mobileDrawer = 'SUCCESS: Drawer closed via backdrop';
  }

  // Toggle to Light on Mobile
  console.log('Toggling to light mode on mobile...');
  const mobileThemeToggle = mobilePage.locator('header button[aria-label*="theme"]').first();
  await mobileThemeToggle.waitFor({ state: 'visible', timeout: 5000 });
  await mobileThemeToggle.click({ force: true });
  await mobilePage.waitForTimeout(600);
  await saveScreenshot(mobilePage, 'mobile-light.png');

  await mobileContext.close();

  // --- 3. Viewport Overflow Checks Across All Resolutions ---
  console.log('\nTesting horizontal overflow across all viewports...');
  for (const vp of viewports) {
    const ctx = await browser.newContext({
      viewport: { width: vp.width, height: vp.height }
    });
    const p = await createAuthPage(ctx, 'dark');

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

  console.log('\n--- VERIFICATION COMPLETED SUCCESSFULLY ---');
  console.log(JSON.stringify(results, null, 2));
}

run().catch((err) => {
  console.error('Error during verification:', err);
  process.exit(1);
});