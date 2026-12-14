$Folder =  $HOME
$MinSize = 100MB
$outputFile = "$HOME/arquivos-grandes.csv"

Get-ChildItem -path $Folder -r -File -ErrorAction SilentlyContinue | where-object {$_.length -gt $MinSize} | Sort-Object Length -Descending |Select-Object Name, Length, FullName, LastWriteTime | Export-Csv -Path $outputFile