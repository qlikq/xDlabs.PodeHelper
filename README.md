```text
             .oo.
           .o$$$$$o.       o$             .o$
           $$$'   `$$$o.   $$             $$$
 o$    $o  $$$      `$$$   $$  .o$$$o.    $$$$$o.  .o$$o.
   `$..$'.  $$$      $$$.  $$      `$$    $$' `$$  $$'
     .$$.`:. $$$    o$$':  $$  .o$$$$$    $$   $$  `$$$$o.
   .$$'`$$.:: $$$oo$$$'.:  $$  $$' `$$    $$$  $$      `$$
   $'    `$'   `$$$$$"'.:' $$  `$$$$$$$   `$$$$$' `$$$$$'      \>xDlabs.iNfO
```

# xDlabs.PodeHelper

A lightweight **Tailwind CSS + DaisyUI** web UI framework for **Pode**, featuring built-in theme switching and real-time data updates without page reloads.

## Installation from `xDlabs-Public` feed

```powershell
Register-PSResourceRepository -Name 'xDlabs-Public' -Uri 'https://pkgs.dev.azure.com/xDlabs/xDlabs.Public/_packaging/xDlabs-Public/nuget/v3/index.json' -Trusted
Install-PSResource -Name 'xDlabs.PodeHelper' -Repository 'xDlabs-Public'
```

## Code Signing
All `xDlabs` modules are digitally signed with a public Code Signing certificate:
- **Subject:** `CN=xDlabs Grzegorz Kulikowski, O=xDlabs Grzegorz Kulikowski, L=Gdańsk, S=pomorskie, C=PL`
- **Issuer:** `CN=Certum Code Signing 2021 CA, O=Asseco Data Systems S.A., C=PL`
- **Thumbprint:** `36B7A51BCAE481C66ACECF4F7CF7BADAEA7D8D81`

## Example

```powershell
$table = New-xDPodeLiveTable -Id 'orders' -ApiUrl '/api/orders' -Columns @('orderId', 'principal', 'status') -RefreshSeconds 5
$html  = New-xDPodePage -Title 'AAAPermission' -Badge 'NOC' -Theme 'night' -Content $table
Write-PodeHtmlResponse -Value $html
```
