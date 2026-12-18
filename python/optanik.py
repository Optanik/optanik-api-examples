"""Optanik REST API examples in plain Python 3 (no packages needed).

    export OPTANIK_API_KEY=opt_rest_...        # Optanik -> Settings -> REST API
    export OPTANIK_WORKSPACE_ID=12345          # shown on the same page
    python3 optanik.py devices
"""
import json
import os
import sys
import urllib.error
import urllib.parse
import urllib.request

BASE = os.environ.get("OPTANIK_API_URL", "https://app.optanik.com").rstrip("/")


def call(method: str, path: str, query: dict | None = None, body: dict | None = None):
    key = os.environ.get("OPTANIK_API_KEY")
    if not key:
        sys.exit("Set OPTANIK_API_KEY to an opt_rest_ key from Optanik -> Settings -> REST API.")
    if "{tenant_id}" in path:
        ws = os.environ.get("OPTANIK_WORKSPACE_ID") or sys.exit("Set OPTANIK_WORKSPACE_ID (Settings -> REST API shows it).")
        path = path.replace("{tenant_id}", ws)
    url = BASE + path
    if query:
        url += "?" + urllib.parse.urlencode({k: v for k, v in query.items() if v not in (None, "")})
    data = json.dumps(body).encode() if body is not None else None
    req = urllib.request.Request(url, data=data, method=method, headers={
        "Authorization": f"Bearer {key}", "Accept": "application/json", "User-Agent": "optanik-api-examples/1.0",
        **({"Content-Type": "application/json"} if data else {})})
    with urllib.request.urlopen(req, timeout=60) as r:
        raw = r.read()
    return json.loads(raw) if raw else None


EXAMPLES = {
    # read-only key
    "workspaces": lambda: call("GET", "/api/user-workspaces/mine"),
    "devices": lambda: call("GET", "/api/user-workspaces/{tenant_id}/devices", {"limit": 50}),
    "patches": lambda: call("GET", "/api/patches/{tenant_id}/overview"),
    "security": lambda: call("GET", "/api/security/{tenant_id}/overview"),
    "bitlocker": lambda: call("GET", "/api/security/{tenant_id}/bitlocker-archive", {"q": sys.argv[2] if len(sys.argv) > 2 else ""}),
    "tickets": lambda: call("GET", "/api/tickets/{tenant_id}/workspace", {"status": "open"}),
    # Full access key
    "new-ticket": lambda: call("POST", "/api/tickets/{tenant_id}/workspace", body={
        "subject": sys.argv[2] if len(sys.argv) > 2 else "Test ticket from the API",
        "description": "Created with optanik-api-examples.", "priority": "normal"}),
}

if __name__ == "__main__":
    if len(sys.argv) < 2 or sys.argv[1] not in EXAMPLES:
        sys.exit("usage: python3 optanik.py " + "|".join(EXAMPLES) + " [argument]")
    try:
        print(json.dumps(EXAMPLES[sys.argv[1]](), indent=2))
    except urllib.error.HTTPError as e:
        sys.exit(f"Optanik API returned {e.code}: {e.read().decode(errors='replace')[:300]}")
