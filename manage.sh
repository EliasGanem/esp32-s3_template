#!/bin/bash

# --- CONFIGURACIÓN ---
# Usa la variable de entorno IDF_PATH si ya existe, o apunta a ~/esp-idf por defecto
IDF_PATH_GLOBAL="${IDF_PATH:-$HOME/esp-idf}"
PORT="/dev/ttyACM0"
BAUD="460800"

# --- LÓGICA DE ENTORNO ---
load_env() {
    if ! command -v idf.py &> /dev/null; then
        if [ ! -f "$IDF_PATH_GLOBAL/export.sh" ]; then
            echo "❌ Error: No se encontró ESP-IDF en $IDF_PATH_GLOBAL"
            exit 1
        fi
        echo "🔧 Cargando entorno de ESP-IDF desde $IDF_PATH_GLOBAL..."
        . "$IDF_PATH_GLOBAL/export.sh" > /dev/null 2>&1
    fi
}

case "$1" in
    build)
        load_env
        idf.py build
        ;;
    flash)
        load_env
        idf.py -p "$PORT" -b "$BAUD" flash
        ;;
    monitor)
        load_env
        idf.py -p "$PORT" monitor
        ;;
    all)
        load_env
        idf.py build && idf.py -p "$PORT" -b "$BAUD" flash monitor
        ;;
    debug)
        load_env
        echo "🐞 Levantando servidor OpenOCD (JTAG nativo S3)..."
        openocd -f board/esp32s3-builtin.cfg
        ;;
    gdb)
        load_env
        idf.py gdb
        ;;
    clean)
        load_env
        idf.py fullclean
        ;;
    menu)
        load_env
        idf.py menuconfig
        ;;
    *)
        echo "Uso: ./manage.sh {build|flash|monitor|all|debug|gdb|clean|menu}"
        exit 1
        ;;
esac