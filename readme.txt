1- Actualizar submodulos recursivamente: git submodule update --init --recursive
2- instalar dependencias de idf:
- cd vendor/espidf-v5.2.1
- ./install.sh esp32s3

------------------------------------------------------
lauunch.json - para hacer debug

{
    "version": "0.2.0",
    "configurations": [
        {
            "name": "Debug ESP32-S3 (OpenOCD)",
            "type": "cppdbg",
            "request": "launch",
            "MIMode": "gdb",
            "miDebuggerPath": "/home/elias/.espressif/tools/xtensa-esp-elf-gdb/12.1_20231023/xtensa-esp-elf-gdb/bin/xtensa-esp32s3-elf-gdb",
            "program": "${workspaceFolder}/build/prueba.elf",
            "setupCommands": [
                {
                    "text": "target remote localhost:3333"
                },
                {
                    "text": "mon reset halt"
                },
                {
                    "text": "thb app_main"
                }
            ],
            "cwd": "${workspaceFolder}",
            "externalConsole": false
        }
    ]
}
------------------------------------------------------