function New-xDPodeLiveTable {
    <#
    .SYNOPSIS
        Generates a DaisyUI table that automatically refreshes from a REST endpoint without reloading the page.

    .DESCRIPTION
        Instead of writing JavaScript polling code by hand, you give this function a table ID,
        an API URL (e.g. '/api/orders'), column names, and a refresh interval in seconds.
        The table fetches JSON in the background and updates its rows automatically.

    .PARAMETER Id
        Unique HTML element ID for the table (e.g. 'ordersTable').

    .PARAMETER ApiUrl
        API endpoint URL returning a JSON array of objects (e.g. '/api/orders').

    .PARAMETER Columns
        List of JSON property names to display as table columns.

    .PARAMETER RefreshSeconds
        Refresh interval in seconds (defaults to 5).

    .EXAMPLE
        $tableHtml = New-xDPodeLiveTable -Id 'ordersTable' -ApiUrl '/api/orders' -Columns @('orderId', 'principal', 'status') -RefreshSeconds 5

        Creates a table that refreshes every 5 seconds from /api/orders.
    #>
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([string])]
    param(
        [Parameter(Mandatory)]
        [string]$Id,

        [Parameter(Mandatory)]
        [string]$ApiUrl,

        [Parameter(Mandatory)]
        [string[]]$Columns,

        [Parameter()]
        [int]$RefreshSeconds = 5
    )

    $headers = ($Columns | ForEach-Object { "<th>$_</th>" }) -join ''
    $colsJson = ($Columns | ConvertTo-Json -Compress)
    $intervalMs = $RefreshSeconds * 1000

    $html = @'
<div class="overflow-x-auto">
  <table class="table table-zebra table-sm font-mono">
    <thead><tr>__HEADERS__</tr></thead>
    <tbody id="__ID__Body"></tbody>
  </table>
</div>
<script>
  (function() {
    const cols = __COLS__;
    async function refresh() {
      try {
        const rows = await (await fetch('__API__')).json();
        const body = document.getElementById('__ID__Body');
        body.innerHTML = rows.length ? rows.map(r => '<tr>' + cols.map(c => `<td>${r[c] ?? ''}</td>`).join('') + '</tr>').join('') : `<tr><td colspan="${cols.length}" class="opacity-60">No data</td></tr>`;
      } catch (e) {}
    }
    refresh();
    setInterval(refresh, __INTERVAL__);
  })();
</script>
'@

    if ($PSCmdlet.ShouldProcess($Id, "Generate live-refreshing table for $ApiUrl")) {
        return $html.Replace('__HEADERS__', $headers).Replace('__ID__', $Id).Replace('__COLS__', $colsJson).Replace('__API__', $ApiUrl).Replace('__INTERVAL__', "$intervalMs")
    }
}
