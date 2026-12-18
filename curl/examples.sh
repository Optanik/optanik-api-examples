#!/bin/sh
# Optanik REST API with curl. Set these first:
#   export OPTANIK_API_KEY=opt_rest_...      (Optanik -> Settings -> REST API)
#   export OPTANIK_WORKSPACE_ID=12345        (shown on the same page)
: "${OPTANIK_API_KEY:?set OPTANIK_API_KEY}" "${OPTANIK_WORKSPACE_ID:?set OPTANIK_WORKSPACE_ID}"
API=https://app.optanik.com
AUTH="Authorization: Bearer $OPTANIK_API_KEY"
WS=$OPTANIK_WORKSPACE_ID

echo "== Workspaces";      curl -sS -H "$AUTH" "$API/api/user-workspaces/mine"; echo
echo "== Devices";         curl -sS -H "$AUTH" "$API/api/user-workspaces/$WS/devices?limit=50"; echo
echo "== Patch overview";  curl -sS -H "$AUTH" "$API/api/patches/$WS/overview"; echo
echo "== Security";        curl -sS -H "$AUTH" "$API/api/security/$WS/overview"; echo
echo "== Open tickets";    curl -sS -H "$AUTH" "$API/api/tickets/$WS/workspace?status=open"; echo

# Create a ticket (Full access key):
# curl -sS -X POST -H "$AUTH" -H "Content-Type: application/json" \
#   -d '{"subject":"Printer offline","description":"Second floor","priority":"high"}' \
#   "$API/api/tickets/$WS/workspace"
