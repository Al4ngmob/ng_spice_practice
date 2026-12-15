#!/bin/bash
MODO="$1"
ARCHIVO="$2"
CARPETA="$3"
NOMBRE="$4"

cp "$ARCHIVO" /mnt/c/Users/alang/AppData/Local/Temp/sim_temp.cir

if [ "$MODO" = "batch" ]; then
  /mnt/c/Users/alang/OneDrive/Escritorio/Programas/Spice64/bin/ngspice_con.exe -b -r 'C:\Users\alang\AppData\Local\Temp\sim_temp.raw' 'C:\Users\alang\AppData\Local\Temp\sim_temp.cir'
  cp /mnt/c/Users/alang/AppData/Local/Temp/sim_temp.raw "$CARPETA/$NOMBRE.raw"
else
  /mnt/c/Users/alang/OneDrive/Escritorio/Programas/Spice64/bin/ngspice.exe 'C:\Users\alang\AppData\Local\Temp\sim_temp.cir'
fi
