function New-xDPodePage {
    <#
    .SYNOPSIS
        Tworzy gotowa strone HTML dla serwera Pode z ukladem Tailwind CSS + DaisyUI i przelacznikiem motywow.

    .DESCRIPTION
        Wyobraz sobie gotowy szablon strony internetowej z gorna belka, bocznym menu i ciemnym/jasnym motywem.
        Zamiast pisac za kazdym razem caly kod HTML i CSS od zera, podajesz tytul, linki do menu
        oraz wlasna tresc (Content), a funkcja zwraca kompletny dokument HTML gotowy do wyslania przez Write-PodeHtmlResponse.

    .PARAMETER Title
        Tytul strony wyswietlany w naglowku i na karcie przegladarki.

    .PARAMETER Badge
        Krotka etykieta obok tytulu (np. 'CyberOps NOC').

    .PARAMETER Theme
        Domyslny motyw DaisyUI: 'night', 'dark', 'light', 'corporate' lub 'synthwave'.

    .PARAMETER SidebarLinks
        Tablica hashy (@{ Label = 'Dashboard'; Href = '#kpi' }) budujaca lewe menu pionowe.

    .PARAMETER Content
        Glowna tresc HTML umieszczana w obszarze roboczym strony.

    .EXAMPLE
        $html = New-xDPodePage -Title 'AAAPermission' -Badge 'NOC' -Theme 'night' -Content '<h1>Hello</h1>'

        Generuje kompletna strone HTML w motywie night z naglowkiem Hello.
    #>
    [CmdletBinding(SupportsShouldProcess)]
    [OutputType([string])]
    param(
        [Parameter(Mandatory)]
        [string]$Title,

        [Parameter()]
        [string]$Badge = 'xDlabs',

        [Parameter()]
        [ValidateSet('night', 'dark', 'light', 'corporate', 'synthwave')]
        [string]$Theme = 'night',

        [Parameter()]
        [hashtable[]]$SidebarLinks = @(),

        [Parameter(Mandatory)]
        [string]$Content
    )

    $navItems = ($SidebarLinks | ForEach-Object {
        "<li><a href=`"$($_.Href)`">$($_.Label)</a></li>"
    }) -join "`n"

    $template = @'
<!DOCTYPE html>
<html lang="en" data-theme="__THEME__">
<head>
  <meta charset="utf-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>__TITLE__</title>
  <link href="https://cdn.jsdelivr.net/npm/daisyui@4.12.14/dist/full.min.css" rel="stylesheet" type="text/css" />
  <script src="https://cdn.tailwindcss.com"></script>
</head>
<body class="min-h-screen bg-base-300 flex flex-col font-sans">
  <header class="navbar bg-base-100 border-b border-base-300 px-4 h-14 min-h-0">
    <div class="flex-1 gap-3">
      <span class="font-mono font-bold text-primary">__TITLE__</span>
      <span class="badge badge-primary badge-outline badge-sm font-mono">__BADGE__</span>
    </div>
    <div class="flex-none gap-3 font-mono text-xs">
      <select id="xdThemeSelect" class="select select-bordered select-xs font-mono" onchange="xdSetTheme(this.value)">
        <option value="night">night</option>
        <option value="dark">dark</option>
        <option value="light">light</option>
        <option value="corporate">corporate</option>
        <option value="synthwave">synthwave</option>
      </select>
    </div>
  </header>
  <div class="flex flex-1">
    <aside class="w-56 bg-base-100 border-r border-base-300 p-3">
      <ul class="menu menu-sm font-mono gap-1">
        __NAV__
      </ul>
    </aside>
    <main class="flex-1 p-6 space-y-6">
      __CONTENT__
    </main>
  </div>
  <script>
    const xdSaved = localStorage.getItem('xdlabs-theme') || '__THEME__';
    document.documentElement.setAttribute('data-theme', xdSaved);
    document.getElementById('xdThemeSelect').value = xdSaved;
    function xdSetTheme(t) {
      document.documentElement.setAttribute('data-theme', t);
      localStorage.setItem('xdlabs-theme', t);
    }
  </script>
</body>
</html>
'@

    if ($PSCmdlet.ShouldProcess($Title, 'Generate Pode Tailwind + DaisyUI HTML page')) {
        return $template.Replace('__THEME__', $Theme).Replace('__TITLE__', $Title).Replace('__BADGE__', $Badge).Replace('__NAV__', $navItems).Replace('__CONTENT__', $Content)
    }
}
