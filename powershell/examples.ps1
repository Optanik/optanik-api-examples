# Optanik REST API examples (PowerShell 5.1 or 7+). Read-only key for 1-5, Full access key for 6.
Import-Module "$PSScriptRoot\Optanik.psm1" -Force

# 1. Workspaces this key can see
Invoke-Optanik GET '/api/user-workspaces/mine' | ConvertTo-Json -Depth 5

# 2. Devices in the workspace (search by name with -Query @{ q = 'HQ-' })
Invoke-Optanik GET '/api/user-workspaces/{tenant_id}/devices' -Query @{ limit = 50 } | ConvertTo-Json -Depth 5

# 3. Patch overview: what is missing across the fleet
Invoke-Optanik GET '/api/patches/{tenant_id}/overview' | ConvertTo-Json -Depth 6

# 4. Security overview and a BitLocker recovery key search (keys are masked unless the key has secrets:read)
Invoke-Optanik GET '/api/security/{tenant_id}/overview' | ConvertTo-Json -Depth 6
Invoke-Optanik GET '/api/security/{tenant_id}/bitlocker-archive' -Query @{ q = 'HQ-DESK-04' } | ConvertTo-Json -Depth 6

# 5. Open tickets
Invoke-Optanik GET '/api/tickets/{tenant_id}/workspace' -Query @{ status = 'open' } | ConvertTo-Json -Depth 6

# 6. Create a ticket (Full access key)
# Invoke-Optanik POST '/api/tickets/{tenant_id}/workspace' -Body @{
#     subject     = 'Printer on the second floor is offline'
#     description = 'Reported by reception at 9:10.'
#     priority    = 'high'
# }
