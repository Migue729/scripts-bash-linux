#!/bin/bash

# ===========================
# LIMPIEZA AUTOMÁTICA
# ===========================

DIRECTORIO="/tmp"
TIPO_ARCHIVO="log"
DIAS_ANTIGUEDAD=7
REPORTE="reporte_limpieza.txt"
FECHA=$(date)

echo "=============================" >> $REPORTE
echo "Limpieza ejecutada: $FECHA" >> $REPORTE

if [ -d "$DIRECTORIO" ]; then
    echo "Directorio válido." >> $REPORTE

    find $DIRECTORIO -type f -name "*.$TIPO_ARCHIVO" -mtime +$DIAS_ANTIGUEDAD >> $REPORTE

    find $DIRECTORIO -type f -name "*.$TIPO_ARCHIVO" -mtime +$DIAS_ANTIGUEDAD -delete

    echo "Archivos eliminados correctamente." >> $REPORTE
else
    echo "Directorio no existe." >> $REPORTE
fi

