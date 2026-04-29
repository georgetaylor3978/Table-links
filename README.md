# Table-links

External link data for the [Dashboard Directory](https://georgetaylor3978.github.io/Table-of-Contents/).

## Structure

- `DashLinks.csv` — Source data (edit this file to add/modify links)
- `links.json` — Auto-generated JSON consumed by the Dashboard Directory
- `update.bat` — Converts CSV → JSON and pushes to GitHub
- `wizgrey.png` / `wizred.png` — Wizard assets used by the Dashboard Directory

## CSV Format

| Column | Purpose |
|---|---|
| Category | Dashboard category grouping |
| Name | Display name for the dash-card |
| Description | Card description text |
| Link | Target URL the card links to |

## Usage

1. Edit `DashLinks.csv` to add or modify links
2. Run `update.bat` to convert and push changes
