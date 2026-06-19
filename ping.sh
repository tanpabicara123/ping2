#!/bin/bash

# Check if a file containing IP addresses exists
if [ ! -f "ip_list.txt" ]; then
    echo "Error: File 'ip_list.txt' not found."
    exit 1
fi

# Loop through each IP address in the file
while read -r ip; do
    # Simpan output ping ke dalam variabel 'ping_output'
    ping_output=$(ping -c 3 -W 2 "$ip" 2>&1)
    
    # Cek apakah perintah ping sebelumnya berhasil (exit status 0)
    if [ $? -eq 0 ]; then
        # Ekstrak rata-rata (average) latensi dari baris terakhir output ping
        latency=$(echo "$ping_output" | tail -n 1 | awk '{print $4}' | cut -d '/' -f 2)
        
        echo "$ip is reachable (Latensi Rata-rata: ${latency} ms)"
    else
        echo "$ip is not reachable"
    fi
done < "ip_list.txt"
