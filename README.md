# Optanik REST API examples: PowerShell, Python and curl

Ready-to-run examples for the [Optanik](https://optanik.com) REST API: list devices, check patches, search BitLocker recovery keys, read and create tickets. The API covers **457 documented operations** across devices, patching, security, automations, files, software, networking, Optanik Domain, DNS, tickets, Keyring and reports.

| | |
|---|---|
| **Base URL** | `https://app.optanik.com` |
| **Auth** | `Authorization: Bearer opt_rest_...` |
| **Keys** | Created by the workspace owner in **Settings → REST API**; one workspace and one access level (Read-only or Full access) per key |
| **Workspace ID** | Replace `{tenant_id}` in any path with the ID shown on Settings → REST API |
| **Full reference** | [API guide](https://app.optanik.com/api-guide) and the [public catalog](https://app.optanik.com/api/public/mcp-catalog) (every path, parameter and a curl example) |

## Setup

```sh
export OPTANIK_API_KEY=opt_rest_...      # never commit a real key
export OPTANIK_WORKSPACE_ID=12345
```

PowerShell: `$env:OPTANIK_API_KEY = 'opt_rest_...'; $env:OPTANIK_WORKSPACE_ID = '12345'`

## PowerShell

```powershell
Import-Module .\powershell\Optanik.psm1
Invoke-Optanik GET '/api/user-workspaces/{tenant_id}/devices' -Query @{ q = 'HQ-' }
Invoke-Optanik GET '/api/patches/{tenant_id}/overview'
Invoke-Optanik POST '/api/tickets/{tenant_id}/workspace' -Body @{ subject = 'Printer offline'; priority = 'high' }
```

More in [powershell/examples.ps1](powershell/examples.ps1).

## Python (standard library only)

```sh
python3 python/optanik.py devices
python3 python/optanik.py patches
python3 python/optanik.py bitlocker HQ-DESK-04
python3 python/optanik.py new-ticket "Printer offline"   # Full access key
```

## curl

```sh
sh curl/examples.sh
```

## Useful paths

| What | Method and path | Key |
|---|---|---|
| Workspaces this key can see | `GET /api/user-workspaces/mine` | Read-only |
| Devices | `GET /api/user-workspaces/{tenant_id}/devices?q=&limit=` | Read-only |
| Patch overview | `GET /api/patches/{tenant_id}/overview` | Read-only |
| One device's patches | `GET /api/patches/{tenant_id}/devices/{device_id}` | Read-only |
| Scan / install patches | `POST /api/patches/{tenant_id}/scan`, `/install` | Full |
| Security overview | `GET /api/security/{tenant_id}/overview` | Read-only |
| BitLocker key search | `GET /api/security/{tenant_id}/bitlocker-archive?q=` | Read-only (values need `secrets:read`) |
| Automations / run one | `GET /api/automations/{tenant_id}`, `POST .../{automation_id}/run` | Read-only / Full |
| Tickets | `GET /api/tickets/{tenant_id}/workspace?status=open` | Read-only |
| Create a ticket | `POST /api/tickets/{tenant_id}/workspace` | Full |
| Reports | `GET /api/reports/{tenant_id}` | Read-only |

## Keep keys safe

Use Read-only unless a script must change something. One named key per script or integration, with an expiry. Keep keys in environment variables or a secret store, never in code or tickets. Revoke a key in Settings → REST API the moment it may have leaked.

## Want an AI to do this instead?

The same operations are exposed to Claude, ChatGPT, Cursor and VS Code through Optanik's MCP server: [optanik-mcp](https://github.com/Optanik/optanik-mcp).

## Get Optanik

Free for homelabs and personal use up to 30 computers, and free on one machine for a business: [create an account](https://app.optanik.com/login?mode=register&type=personal) · [live demo](https://demo.optanik.com) · [pricing](https://optanik.com/pricing)
