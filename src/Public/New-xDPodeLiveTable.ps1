function New-xDPodeLiveTable {
    <#
    .SYNOPSIS
        Generuje tabele DaisyUI, ktora sama odswieza dane z endpointu REST bez przeladowania strony.

    .DESCRIPTION
        Zamiast recznie pisac kod JavaScript do pobierania danych co kilka sekund, podajesz ID tabeli,
        adres API (np. '/api/orders'), nazwy kolumn oraz interwal odswiezania w sekundach.
        Tabela sama pobiera JSON i aktualizuje wiersze w tle.

    .PARAMETER Id
        Unikalne ID elementu HTML tabeli (np. 'ordersTable').

    .PARAMETER ApiUrl
        Sciezka lub adres URL endpointu zwracajacego tablice obiektow JSON (np. '/api/orders').

    .PARAMETER Columns
        Lista nazw wlasciwosci JSON do wyswietlenia jako kolumny tabeli.

    .PARAMETER RefreshSeconds
        Co ile sekund tabela ma odswiezac dane (domyslnie 5).

    .EXAMPLE
        $tableHtml = New-xDPodeLiveTable -Id 'ordersTable' -ApiUrl '/api/orders' -Columns @('orderId', 'principal', 'status') -RefreshSeconds 5

        Tworzy tabele odswiezajaca sie co 5 sekund z /api/orders.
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
