# Abre los documentos de docs/ en Word, actualiza el índice, guarda y exporta el PDF.
# Uso (después de python herramientas/generar_documentos.py):
#   powershell -ExecutionPolicy Bypass -File herramientas\actualizar_indices.ps1
# Usa un Word nuevo por documento y solo actualiza el índice: con $doc.Fields.Update() o con varios
# documentos en el mismo Word, Word se quedaba esperando un diálogo invisible.
$docs = Join-Path (Split-Path $PSScriptRoot -Parent) "docs"
$nombres = "HoraDorada_Portafolio_de_evidencias_beta", "HoraDorada_Manual_de_usuario", "HoraDorada_Reporte_de_pruebas_beta"
foreach ($n in $nombres) {
    $word = New-Object -ComObject Word.Application
    $word.Visible = $false
    $word.DisplayAlerts = 0
    try {
        # Rutas como [string]: el resultado de Join-Path llega envuelto a COM y ExportAsFixedFormat se queda colgado
        [string]$docx = Join-Path $docs "$n.docx"
        [string]$pdf = Join-Path $docs "$n.pdf"
        $doc = $word.Documents.Open($docx, $false, $false, $false)
        foreach ($toc in $doc.TablesOfContents) { $toc.Update() }
        $doc.Save()
        $doc.ExportAsFixedFormat($pdf, 17)   # 17 = PDF
        "{0}: {1} páginas" -f $n, $doc.ComputeStatistics(2)
        $doc.Close(0)
    }
    finally {
        $word.Quit()
        [void][Runtime.InteropServices.Marshal]::ReleaseComObject($word)
    }
}
