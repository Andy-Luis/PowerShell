$data = Invoke-RestMethod `
    -Uri "https://api.staging.compratoday.com/DeliveryContact/GetAllContactsGPSLocation" `
    -Method Get `
    -Headers @{"accept"="/"; "BackOffice-Key"="test"}

"Total IDs: $($data.Count)"
"GF1: $(( $data | Where-Object { $_.zoneName -eq 'GF1' } ).Count)"
"GF2: $(( $data | Where-Object { $_.zoneName -eq 'GF2' } ).Count)"
"GF3: $(( $data | Where-Object { $_.zoneName -eq 'GF3' } ).Count)"

# SECCIÓN NUEVA: DETECTAR DUPLICADOS

$duplicados = $data |
    Group-Object id |
    Where-Object { $_.Count -gt 1 }

"Duplicados encontrados: $($duplicados.Count)"

if ($duplicados.Count -gt 0) {
    "Lista de IDs duplicados:"
    $duplicados | ForEach-Object {
        "ID: $($.Name) - Repeticiones: $($.Count)"
    }
} else {
    "No hay IDs duplicados."
}
