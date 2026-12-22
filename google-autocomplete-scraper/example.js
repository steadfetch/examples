import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

const run = await client.actor('steadfetch/google-autocomplete-scraper').call({
  keywords: ['solar panels'],
  language: 'en',
  country: 'us',
  expansionPatterns: ['questionPrefixes'],
  maxDepth: 1,
  maxQueries: 50,
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
console.log(JSON.stringify(items, null, 2));
