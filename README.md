# Automated Daily Merch Email Generator

**n8n workflow that generates and sends daily merchandising emails from Airtable data using MJML templates and Mailchimp integration.**

![n8n Workflow](screenshots/n8n_workflow.png)

## Overview

A cron-driven automation workflow that:
1. Fetches trending items from Airtable
2. Applies selection logic and de-duplication
3. Fills a responsive MJML email template
4. Sends campaigns via Mailchimp (or dry-runs for preview)
5. Logs results and sends notifications on errors

## Features

- **Scheduled Execution** — Configurable cron trigger for daily/weekly sends
- **Airtable Integration** — Pulls product data with filtering and sorting
- **MJML Templates** — Responsive, mobile-friendly email designs
- **UTM Tracking** — Automatic campaign attribution on all links
- **De-duplication** — Prevents repeat items within configurable windows
- **Dry-Run Mode** — Preview HTML/TXT output before live sends
- **Error Notifications** — Gmail alerts on workflow failures

## Generated Email Preview

![Generated Email](screenshots/generated%20email.png)

## Project Structure

```
├── n8n-workflow.json       # Sanitized n8n workflow export
├── templates/
│   ├── v1.mjml             # Source MJML template
│   └── v1.html             # Compiled HTML
├── config/
│   └── settings.json       # Send time, sections, UTM config
├── data/
│   └── items.sample.json   # Mock data for dry-runs
├── postman/
│   └── collection.json     # API testing collection
├── scripts/
│   └── compile_mjml.sh     # MJML compilation helper
└── screenshots/            # Workflow and output previews
```

## Quick Start

### 1. Import Workflow
Import `n8n-workflow.json` into your n8n instance.

### 2. Configure Credentials
Set up the following in n8n:
- **Airtable API Token** — For data access
- **Mailchimp API Key** — For campaign sending
- **Gmail** (optional) — For error notifications

### 3. Environment Variables
```env
DRY_RUN=true              # Set false for live sends
AIRTABLE_BASE_ID=appXXXX
AIRTABLE_TABLE=Items
```

### 4. Test with Dry Run
Execute the workflow with `DRY_RUN=true` to preview output without sending.

## Tech Stack

| Component | Technology |
|-----------|------------|
| Automation | n8n |
| Data Source | Airtable |
| Email Templates | MJML |
| Email Delivery | Mailchimp |
| Notifications | Gmail |

## Configuration

Edit `config/settings.json` to customize:

```json
{
  "send_time_cron": "0 15 * * 1-6",
  "sections": [{ "name": "featured", "count": 6 }],
  "utm": {
    "source": "newsletter",
    "medium": "email",
    "campaign": "daily-merch"
  }
}
```

## Security Notes

- All API keys and secrets are stored in n8n credentials (not in workflow JSON)
- The exported workflow file is sanitized with placeholder values
- Never commit actual credentials to version control

## License

MIT
