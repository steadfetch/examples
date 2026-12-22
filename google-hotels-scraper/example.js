import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const run = await client.actor('steadfetch/google-hotels-scraper').call({
  city: 'Barcelona',
  maxResults: 40,
  currency: 'EUR',
  language: 'en',
  country: 'es',
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
console.log(JSON.stringify(items, null, 2));
