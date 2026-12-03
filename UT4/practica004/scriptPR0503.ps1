Write-Host "Iniciando proceso padre e hijo..." -ForegroundColor Cyan
$padre = Start-Process powershell.exe -ArgumentList '-NoExit', '-Command', 'Start-Process powershell.exe -ArgumentList "-NoExit"' -PassThru

Start-Sleep -Seconds 2

Write-Host "`nProcesos activos detectados (Padre e Hijo):"
Get-CimInstance Win32_Process | 
Where-Object { $_.ProcessId -eq $padre.Id -or $_.ParentProcessId -eq $padre.Id } | 
Format-Table Name, ProcessId, ParentProcessId -AutoSize

Read-Host "Pulsa ENTER para finalizar el árbol de procesos completo"


Get-CimInstance Win32_Process -Filter "ParentProcessId = $($padre.Id)" | ForEach-Object {
    Stop-Process -Id $_.ProcessId -Force
}
Stop-Process -Id $padre.Id -Force

Write-Host "Árbol de procesos finalizado correctamente." 
