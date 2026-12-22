import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const run = await client.actor('steadfetch/career-site-jobs-scraper').call({
  careerSites: ['https://boards.greenhouse.io/stripe', 'https://boards.greenhouse.io/anthropic'],
  locations: ['London'],
  maxItems: 50,
  maxItemsPerSite: 25,
  includeDescription: false,
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
console.log(JSON.stringify(items, null, 2));
