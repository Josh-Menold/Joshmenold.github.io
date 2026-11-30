# WOC Marketing — Advertising Effectiveness
**IS 3060 | Track G: Marketing | Team Marketing**

Team: Josh Menold, Cameron Tusa, Maxwell Barlow. The proposal's business problem is WOC's limited ability to determine which ads attract new customers using clicks and views alone. Our recommendation is to pilot a business intelligence dashboard linking ad spending to verified first-time purchases, with transparent attribution, privacy controls and human-reviewed AI summaries.

## Repository navigation
| Milestone | Artifact | Status |
|---|---|---|
| [Proposal](00-proposal/) | Original proposal summary | Recovered summary |
| [Lab 1: Tableau and strategy](01-tableau-strategy/) | Original CSV, channel summary, reconstructed dashboard PNG | Original Tableau export/workbook still needed |
| [Lab 2: Database logic](02-database-logic/) | SQLite schema and runnable data loader | New final-assembly design |
| [Lab 3: Wix and cloud](03-wix-cloud/) | Landing-page and cloud evaluation design | Original Wix screenshots/link needed |
| [Lab 4: Vibe-coded prototype](04-vibe-coded-prototype/) | Working browser dashboard demo; separate SQLite proof of concept | New final-assembly demo; original backend needed |
| [Lab 5: Cybersecurity](05-cybersecurity-risk-register/) | Proposed risk register | New final-assembly register |
| [Lab 6: Implementation and AI governance](06-implementation-ai-governance/) | Proposed rollout, pilot gates and controls | New final-assembly roadmap |
| [Research paper](07-research-paper/) | Word document and verification note | Confirm interview details |

## Executive takeaway
The supplied data covers 800 unique ads. Email Newsletter has the highest reported revenue-to-spend ratio, but the dataset cannot establish whether conversions are first-time purchases or incremental sales. WOC should connect campaign and customer purchase records, reconcile data quality, and validate attribution before moving budgets.

## Run the demo
Open `04-vibe-coded-prototype/index.html` locally. Run `python 02-database-logic/load_demo.py` to inspect the aggregate data using SQLite. No dependencies beyond Python's standard library are needed for the loader.

## Provenance and limitations
Original milestone materials should be retained in the existing repository and used in the live presentation. Reconstructed/new artifacts in this package are clearly labeled; they do not establish historical completion or commit dates. No customer-level purchases are supplied. Keep the repository private if it contains course-restricted or interview information, and grant instructor access as required.
