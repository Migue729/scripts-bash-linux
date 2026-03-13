#!/bin/bash

# ==============================
# PANEL DE USUARIO - MONITOREO
# ==============================

REPORTE="reporte_sistema.txt"
FECHA=$(date)

# Variables del sistema
USUARIO=$(whoami)
HOST=$(hostname)
SO=$(grep PRETTY_NAME /etc/os-release | cut -d '"' -f2)
UPTIME=$(uptime -p)
DISCO=$(df -h / | awk 'NR==2 {print $5}')
RAM=$(free -h | awk '/Mem:/ {print $7}')

UMBRAL_DISCO=80
MAX_INTENTOS=3
CONTADOR=0

echo "=============================" >> $REPORTE
echo "Ejecución: $FECHA" >> $REPORTE
echo "=============================" >> $REPORTE

while true
do
echo "====== PANEL DE USUARIO ======"
echo "1) Ver información del sistema"
echo "2) Validar uso de disco"
echo "3) Validar existencia de archivo"
echo "4) Simular intentos"
echo "5) Salir"
read -p "Seleccione una opción: " opcion

case $opcion in

1)
    echo "Usuario: $USUARIO"
    echo "Host: $HOST"
    echo "Sistema Operativo: $SO"
    echo "Fecha: $FECHA"
    echo "Tiempo activo: $UPTIME"
    echo "Uso de disco: $DISCO"
    echo "RAM disponible: $RAM"

    echo "Información mostrada correctamente." >> $REPORTE
;;

2)
    USO_ACTUAL=$(echo $DISCO | tr -d '%')
    if [ $USO_ACTUAL -ge $UMBRAL_DISCO ]; then
        echo "⚠ ALERTA: Uso de disco mayor a $UMBRAL_DISCO%"
        echo "Alerta de disco detectada." >> $REPORTE
    else
        echo "Uso de disco dentro del límite."
        echo "Disco en estado normal." >> $REPORTE
    fi
;;

3)
    read -p "Ingrese ruta del archivo a validar: " ARCHIVO
    if [ -f "$ARCHIVO" ]; then
        echo "El archivo existe."
        echo "Archivo $ARCHIVO verificado." >> $REPORTE
    else
        echo "El archivo NO existe."
        echo "Archivo $ARCHIVO no encontrado." >> $REPORTE
    fi
;;

4)
    CONTADOR=0
    while [ $CONTADOR -lt $MAX_INTENTOS ]
    do
        read -p "Ingrese contraseña (1234): " PASS
        if [ "$PASS" == "1234" ]; then
            echo "Acceso concedido"
            echo "Acceso exitoso." >> $REPORTE
            break
        else
            echo "Incorrecto"
            CONTADOR=$((CONTADOR+1))
        fi
    done

    if [ $CONTADOR -eq $MAX_INTENTOS ]; then
        echo "Número máximo de intentos alcanzado."
        echo "Intentos fallidos." >> $REPORTE
    fi
;;

5)
    echo "Saliendo..."
    exit 0
;;

*)
    echo "Opción inválida"
;;

esac
done



