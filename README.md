# xDlabs.PodeHelper

Lekki framework UI dla **Pode** oparty o **Tailwind CSS + DaisyUI** z przełącznikiem motywów i odświeżaniem danych w czasie rzeczywistym bez przeładowania strony.

## Instalacja z feedu `xDlabs-Public`

```powershell
Install-PSResource -Name 'xDlabs.PodeHelper' -Repository 'xDlabs-Public'
```

## Przykład użycia

```powershell
$table = New-xDPodeLiveTable -Id 'orders' -ApiUrl '/api/orders' -Columns @('orderId', 'principal', 'status') -RefreshSeconds 5
$html  = New-xDPodePage -Title 'AAAPermission' -Badge 'NOC' -Theme 'night' -Content $table
Write-PodeHtmlResponse -Value $html
```
