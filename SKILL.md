# Project Planner Pro Skill

## Overview
Skills for accessing and reporting from Project Planner Pro headless API, including daily task reports, board management, and todo operations.

## Credentials
- **API URL**: http://100.77.62.101:3101/api/headless
- **API Token**: `0ace3db3bd7d0e71f106309bff62dbdc8f1db809538ea19fe40fe1f05a5054d9`
- **Token Stored At**: `/work/.env` (in Anna container)
- **Verified**: todos-agent.py health returns ok, list commands work

## Commands
Run from `/work/` directory:
```bash
/work/todos-agent.py health
/work/todos-agent.py board-list --limit 10
/work/todos-agent.py list --board <BOARD_ID> [--status STATUS] [--limit LIMIT]
```

## API Access
- Headless API base URL: `http://100.77.62.101:3101/api/headless`
- Authentication: Bearer token from HEADLESS_API_TOKEN
- Workspace: `99570bd9-6563-412e-b7db-df44f1cb3328` (Demo Workspace)
- All boards are in this workspace

## Boards Available
- Medical: 2 items (1 due today, 1 high priority - dermatology appointment)
- Shopping: 1 item (order bands)
- Natgeo Family: 1 item (Jasmine Birthday)
- Financial: No active items
- Felix's Mission Control: No active items
- Ideas Board: No active items
- Agent Todos: No active items
- Opal Paper: No active items

## Board IDs
- Medical: `dccab59c-0a14-4094-9ef2-d31f08bcecc0`
- Shopping: `77967fa4-8859-45a0-b520-33a21518f7de`
- Natgeo Family: `40f0adb9-e53f-4511-a1c6-c9f760349bc6`
- Financial: `5c469b54-960b-4032-b250-93ebc9d5665c`
- Felix's Mission Control: `12cf2603-4d03-40e0-91fb-acc8fc2b54fd`
- Ideas Board: `6cc8fedc-a99b-4789-b743-ea0905ccec2b`
- Agent Todos: `d4b71396-2885-4f51-9dab-47eefea40222`
- Opal Paper: `86d2346f-0e2a-4a0c-a9ea-b10242ea5721`

## Report Commands
Generate daily task reports:
```bash
/work/todos-agent.py list --board <BOARD_ID> [--status STATUS] [--limit LIMIT]
```

## Report Format
Daily reports should include:
- Overview (boards scanned, active items, priority breakdown)
- Status breakdown (Working on it, Todo, etc.)
- Urgency analysis (due today, overdue, upcoming)
- Action items with priority flags
- Status emoji indicators (🔥 High, 🟡 Medium, 🟢 Low)
- Attach report as Telegram file, not inline text

## Authentication Details
- **Environment**: Anna container (anna-claw-1)
- **Token Location**: `/work/.env`
- **Verified Working**: todos-agent.py health returns ok
- **Last Verified**: 2026-03-01 21:39 UTC