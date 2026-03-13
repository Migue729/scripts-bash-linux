#!/bin/bash
REPORTE="/home/kali/reporte_limpieza.txt"
REPORTE_MODIFICADO="/home/kali/reporte_modificado.txt"

cp "$REPORTE" "$REPORTE_MODIFICADO"

sed -i 's/ERROR/ADVERTENCIA/g' "$REPORTE_MODIFICADO"
sed -i 's/usuario/administrador/g' "$REPORTE_MODIFICADO"
sed -i '1i\=== REPORTE PROCESADO POR SED ===' "$REPORTE_MODIFICADO"

echo "Reemplazos aplicados con sed:"
echo "  ERROR → ADVERTENCIA"
echo "  usuario → administrador"
echo "  Encabezado agregado"
echo ""
echo "--- Vista previa ---"
cat "$REPORTE_MODIFICADO"

