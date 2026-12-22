# steadfetch/google-hotels-scraper — examples

Get the hotels that Google lists in a city with the nightly price, stars, guest
rating, number of reviews and coordinates. One row per hotel.

Store: https://apify.com/steadfetch/google-hotels-scraper

## Files

- `api-call.sh` — plain REST call (run-sync endpoint), no SDK.
- `example.js` — `apify-client` for Node.js.
- `example.py` — `apify-client` for Python.
- `sample-output.json` — real rows from a run with this kind of input.
- `n8n-workflow.json` — n8n template: daily rows into Google Sheets.
- `make-guide.md` — step-by-step Make guide.

## Quick start

Get a free API token at https://console.apify.com/settings/integrations,
then export it: `export APIFY_TOKEN=...`

Example: hotels in Barcelona, prices in EUR for tomorrow night:

```json
{
  "city": "Barcelona",
  "maxResults": 40,
  "currency": "EUR",
  "language": "en",
  "country": "es"
}
```

`city` is the destination; `maxResults` caps the hotels. Add `checkInDate` and `checkOutDate` for other nights.

Pricing: $1.29 per 1,000 hotels, plus $0.00005 per run start. See the Actor page for the full input schema.

## No-code

**Use case:** record tomorrow's hotel prices of your city every morning into Google Sheets, to compare your rates with nearby hotels and see how prices move before an event.

### n8n — daily rows into Google Sheets

1. Download [`n8n-workflow.json`](./n8n-workflow.json) and import it in n8n: **Workflow menu → Import from File**.
2. Create a **Header Auth** credential named `Apify API token`: header name `Authorization`, value `Bearer <your token>` (copy the token from <https://console.apify.com/account/integrations>). Select it in the **Run the Actor** node. The token stays in your n8n credential — it is not in this repository.
3. In **Append rows to Google Sheet**, paste your spreadsheet URL (share the sheet with the account n8n uses) and the tab name, and pick your Google Sheets credential.
4. Open **Run the Actor** and adjust the input body: `city` is the destination; `maxResults` caps the hotels. Add `checkInDate` and `checkOutDate` for other nights.
5. Activate the workflow. It runs daily at 07:00 (change the schedule on the first node) and appends one row per result, mapped automatically from the JSON fields.

### Make — step by step

1. In Make, create a new scenario and add **Schedule** (e.g. daily at 07:00).
2. Add **HTTP → Make a request**: `POST https://api.apify.com/v2/acts/steadfetch~google-hotels-scraper/run-sync-get-dataset-items`, body type `Raw` / JSON, header `Authorization: Bearer <your Apify token>` (paste your own token here; it stays in your Make scenario), body = the input JSON from the README. Enable *Parse response*.
3. Add **Google Sheets → Add a Row**, pick your spreadsheet and sheet, and map the fields you want from step 2 (each result is one row).
4. Run once with **Run once** to verify the mapping, then activate the scenario.

The Apify token is a credential **you** paste into your own Make scenario; no token is stored in this repository.

Detailed Make instructions for this Actor: [`make-guide.md`](./make-guide.md).

Built by [Steadfetch](https://apify.com/steadfetch) — *web data that doesn't break*.
