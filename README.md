# xDlabs.PodeHelper

A lightweight **Tailwind CSS + DaisyUI** web UI framework for **Pode**, featuring built-in theme switching and real-time data updates without page reloads.

## Installation from `xDlabs-Public` feed

```powershell
Install-PSResource -Name 'xDlabs.PodeHelper' -Repository 'xDlabs-Public'
```

## Example

```powershell
$table = New-xDPodeLiveTable -Id 'orders' -ApiUrl '/api/orders' -Columns @('orderId', 'principal', 'status') -RefreshSeconds 5
$html  = New-xDPodePage -Title 'AAAPermission' -Badge 'NOC' -Theme 'night' -Content $table
Write-PodeHtmlResponse -Value $html
```
