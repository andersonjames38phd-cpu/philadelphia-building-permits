# Philadelphia Building Permits Scraper: Contractor and Construction Leads

[![Apify Actor](https://img.shields.io/badge/Apify-Actor-blue?logo=apify)](https://apify.com/Turboextract/philadelphia-building-permits)
[![License: MIT](https://img.shields.io/badge/License-MIT-green.svg)](LICENSE)
[![Pricing](https://img.shields.io/badge/pricing-%240.002%20per%20permit-brightgreen)](#pricing)

**Export Philadelphia building, plumbing, electrical, mechanical, zoning and demolition permits with scope of work, issue date, contractor name and address, property address, owner, units, stories and map point.** Filter by permit type, commercial or residential, work type, scope keyword or contractor. No API key.

Philadelphia issued 3,126 permits in the 30 days to 11 December, and 88% name a contractor. Plumbing, electrical, residential building and mechanical permits are the most common.

**Try it now →** [apify.com/Turboextract/philadelphia-building-permits](https://apify.com/Turboextract/philadelphia-building-permits)

---

## Why this exists

- The City of Philadelphia publishes every L&I permit in a large table with about 50 columns, including denied and pending applications.
- Contractor name and address often repeat inside one field, and coordinates are stored as map geometry.
- Picking out new construction or commercial work takes filtering by permit type, property type and work type.
- Suppliers, subcontractors and insurers want this week's permits with the contractor in one sheet.

---

## Who this is for

- **Building material and equipment suppliers** selling to active contractors
- **Subcontractors** looking for general contractors with new jobs
- **Solar, roofing, HVAC and security** installers
- **Commercial insurance and surety bond** brokers
- **Real estate investors and developers** tracking new construction

---

## What you get

```json
{
  "permitNumber": "ZP-2026-011423",
  "permitType": "Zoning",
  "propertyType": "Residential",
  "workType": "New construction, addition, GFA change",
  "scopeOfWork": "FOR ERECTION OF AN ATTACHED STRUCTURE WITH ROOF DECK AND ROOF DECK ACCESSORY STRUCTURE WITH ELEVATOR.",
  "issueDate": "2026-12-09",
  "status": "Issued",
  "contractorName": "HYC ARCHITECT PC",
  "contractorAddress": "405 MAPLEWOOD AVE MERION STATION, PA 19066 USA",
  "appliedBy": "Professional / Tradesperson",
  "address": "2129 CHERRY ST",
  "zip": "19103-1026",
  "councilDistrict": "5",
  "useCategory": "Residential - Household Living - Single-Family",
  "latitude": 39.957021250824724,
  "longitude": -75.1754447899672,
  "propertyUrl": "https://atlas.phila.gov/2129%20CHERRY%20ST"
}
```

---

## How it works

```mermaid
flowchart LR
    A[Days and filters] --> B[Philadelphia L&I permits on OpenDataPhilly] --> C[Newest permits first] --> D[Clean rows with contractor and property]
```

---

## Quick start

1. Click **Try for free**.
2. Set **Issued within days**, like 30.
3. Add **Permit types**, like `building`, or **Scope keywords**, like `solar`.
4. Click **Start**, then export to CSV, JSON, Excel or Google Sheets.

### API

```bash
curl -X POST "https://api.apify.com/v2/acts/Turboextract~philadelphia-building-permits/run-sync-get-dataset-items?token=YOUR_TOKEN" \
  -H "Content-Type: application/json" \
  -d '{"issuedWithinDays": 7, "propertyType": "commercial", "onlyWithContractor": true, "maxResults": 1000}'
```

### Python

```python
from apify_client import ApifyClient

client = ApifyClient("YOUR_TOKEN")
run = client.actor("Turboextract/philadelphia-building-permits").call(run_input={"workTypes": ["new construction"]})
for row in client.dataset(run["defaultDatasetId"]).iterate_items():
    print(row["contractorName"], row["address"], row["scopeOfWork"])
```

---

## Input fields

| Field | Default | What it does |
|---|---|---|
| `issuedWithinDays` | 30 | Permits issued in the last N days |
| `permitTypes` | – | Words in the permit type |
| `propertyType` | any | Commercial or residential |
| `workTypes` | – | Words in the type of work |
| `keywords` | – | Words in the scope of work |
| `contractors` | – | Words in the contractor name |
| `onlyWithContractor` | false | Skip owner-pulled permits |
| `maxResults` | 50 | Total cap per run |

---

## Pricing

**$0.002 per permit delivered.** 1,000 permits cost $2.

| Option | 1,000 permits |
|---|---|
| **Philadelphia Building Permits** | **$2** |
| Paid construction lead services | $100s per month |
| Searching the city permit portal by hand | hours every week |

---

## Common use cases

- **Contractor prospecting** from who pulled permits this week
- **Competitor tracking** by contractor name
- **New construction alerts** for suppliers and lenders
- **Trade-specific lists** with scope keywords like roof, kitchen or sprinkler
- **Datasets** on Philadelphia construction activity for research or AI

---

## Tips for best results

- Schedule a weekly run with **Issued within days** at 7.
- Use **Work types** `new construction` for the biggest jobs.
- Zoning permits often name the architect or expediter, not the builder; building permits name the builder.

---

## Pairs well with

- [Pennsylvania New Business Registrations](https://apify.com/Turboextract/pennsylvania-new-businesses): new PA companies every week
- [Building Permit Leads](https://apify.com/Turboextract/building-permit-leads): permits from New York, Chicago, LA, San Francisco, Seattle and Austin
- [Cincinnati Building Permits](https://apify.com/Turboextract/cincinnati-building-permits): Cincinnati permits with project cost

---

## FAQ

**Do I need a key?** No. The actor reads the City of Philadelphia L&I permits table on OpenDataPhilly.

**How fresh is the data?** The city updates it daily.

**Are contractor phone numbers included?** No. The city publishes the contractor name and mailing address only.

**Which permits are included?** Every issued permit type: building, residential building, plumbing, electrical, mechanical, zoning, demolition, fire suppression and site or utility.

---

## SEO keywords

Philadelphia building permits, Philadelphia permit data, Philly contractor leads, construction leads Philadelphia, new construction permits Philadelphia, L&I permits, Philadelphia permit search, building permit scraper

---

## Support

- Actor page: https://apify.com/Turboextract/philadelphia-building-permits
- Issues and questions: open an issue in this repo
- Community Discord: https://discord.gg/8SrXSCpvgj

Built and maintained by [Turboextract](https://apify.com/Turboextract) on the Apify platform.

---

## License

The documentation and examples in this repository are MIT licensed. The actor itself runs on the Apify platform.
