"""Philadelphia Building Permits - Python example.

pip install apify-client
export APIFY_TOKEN=your_token
"""
import os

from apify_client import ApifyClient

client = ApifyClient(os.environ["APIFY_TOKEN"])

# Permits issued in the latest 30 days
run = client.actor("Turboextract/philadelphia-building-permits").call(run_input={
    "issuedWithinDays": 30,
    "maxResults": 1000
})

# Stream every item
for item in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(item.get("contractorName"), item.get("address"), item.get("scopeOfWork"))

# Or fetch one page of items
page = client.dataset(run["defaultDatasetId"]).list_items(limit=100)
print(f"{page.total} items in dataset")
