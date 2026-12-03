const { chromium } = require('playwright');

const POST_TEXT = process.argv[2] || "Can't code. Used to be a problem. Now I ship features faster than when I had to explain what I wanted to engineers.";

(async () => {
  // Connect to existing browser
  const browser = await chromium.connectOverCDP('http://localhost:9222');
  const contexts = browser.contexts();
  const context = contexts[0];
  const pages = context.pages();

  // Find X tab or create new one
  let page = pages.find(p => p.url().includes('x.com')) || pages[0];

  // Go to compose
  await page.goto('https://x.com/compose/post');
  await page.waitForTimeout(2000);

  // Type the post
  const textarea = page.locator('[data-testid="tweetTextarea_0"]');
  await textarea.click();
  await textarea.fill(POST_TEXT);
  await page.waitForTimeout(1000);

  // Click post
  await page.locator('[data-testid="tweetButtonInline"]').click();
  await page.waitForTimeout(3000);

  console.log('Posted:', POST_TEXT);

  await browser.close();
})();
