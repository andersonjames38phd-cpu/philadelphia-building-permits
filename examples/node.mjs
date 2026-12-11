// Philadelphia Building Permits - Node.js example
// npm install apify-client
// APIFY_TOKEN=your_token node node.mjs
import { ApifyClient } from 'apify-client';

const client = new ApifyClient({ token: process.env.APIFY_TOKEN });

// Commercial permits with a contractor this week
const run = await client.actor('Turboextract/philadelphia-building-permits').call({
    "issuedWithinDays": 7,
    "propertyType": "commercial",
    "onlyWithContractor": true,
    "maxResults": 500
});

const { items } = await client.dataset(run.defaultDatasetId).listItems();
for (const item of items) {
    console.log(item.contractorName, item.address, item.scopeOfWork);
}
