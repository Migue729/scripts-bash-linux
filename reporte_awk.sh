 #!/bin/bash
# ============================================================
# Script: reporte_awk.sh
# Descripción: Genera un resumen del reporte de limpieza
#              usando awk para procesar el archivo de texto.
# ============================================================
 
REPORTE="/home/kali/reporte_limpieza.txt"
SALIDA="/home/kali/resumen_reporte.txt"
 
# Verificar que el archivo de reporte existe
if [ ! -f "$REPORTE" ]; then
    echo "No se encontró el archivo de reporte: $REPORTE"
    exit 1
fi
 
echo "======================================"
echo "  RESUMEN DEL REPORTE DE LIMPIEZA"
echo "  Generado: $(date '+%Y-%m-%d %H:%M:%S')"
echo "======================================"
 
# awk: contar cuántas líneas contienen "Eliminado"
TOTAL=$(awk '/Eliminado/{count++} END{print count+0}' "$REPORTE")
echo "Archivos eliminados registrados: $TOTAL"
 
# awk: mostrar solo la fecha y el archivo eliminado (columnas 1 y 2)
echo ""
echo "--- Detalle de eliminaciones ---"
awk '/Eliminado/{print $1, $2}' "$REPORTE"
 
# awk: contar total de líneas del reporte
LINEAS=$(awk 'END{print NR}' "$REPORTE")
echo ""
echo "Total de líneas en el reporte: $LINEAS"
 
# Guardar resumen en archivo de salida
{
    echo "RESUMEN GENERADO: $(date)"
    echo "Archivos eliminados: $TOTAL"
    echo "Líneas del reporte: $LINEAS"
} >> "$SALIDA"
 
echo ""
echo "Resumen guardado en: $SALIDA"

