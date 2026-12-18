# Tiny helper for the Optanik REST API. Import it, then call Invoke-Optanik.
#   $env:OPTANIK_API_KEY      = 'opt_rest_...'   (Optanik -> Settings -> REST API)
#   $env:OPTANIK_WORKSPACE_ID = '12345'          (shown on the same page)
#   Import-Module .\Optanik.psm1
#   Invoke-Optanik GET '/api/user-workspaces/{tenant_id}/devices'
$script:Base = if ($env:OPTANIK_API_URL) { $env:OPTANIK_API_URL.TrimEnd('/') } else { 'https://app.optanik.com' }

function Invoke-Optanik {
    [CmdletBinding()]
    param(
        [Parameter(Mandatory)][ValidateSet('GET', 'POST', 'PUT', 'PATCH', 'DELETE')][string]$Method,
        [Parameter(Mandatory)][string]$Path,
        [hashtable]$Query,
        [object]$Body
    )
    if (-not $env:OPTANIK_API_KEY) { throw 'Set $env:OPTANIK_API_KEY to an opt_rest_ key from Settings -> REST API.' }
    if ($Path -like '*{tenant_id}*') {
        if (-not $env:OPTANIK_WORKSPACE_ID) { throw 'Set $env:OPTANIK_WORKSPACE_ID (Settings -> REST API shows it).' }
        $Path = $Path.Replace('{tenant_id}', $env:OPTANIK_WORKSPACE_ID)
    }
    $uri = $script:Base + $Path
    if ($Query) {
        $pairs = foreach ($k in $Query.Keys) { if ($null -ne $Query[$k] -and "$($Query[$k])" -ne '') { "$k=$([uri]::EscapeDataString([string]$Query[$k]))" } }
        if ($pairs) { $uri += '?' + ($pairs -join '&') }
    }
    $params = @{ Method = $Method; Uri = $uri; Headers = @{ Authorization = "Bearer $env:OPTANIK_API_KEY"; Accept = 'application/json' }; UserAgent = 'optanik-api-examples/1.0' }
    if ($null -ne $Body) { $params.Body = ($Body | ConvertTo-Json -Depth 10); $params.ContentType = 'application/json' }
    Invoke-RestMethod @params
}

Export-ModuleMember -Function Invoke-Optanik
