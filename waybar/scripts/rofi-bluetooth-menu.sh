#!/usr/bin/env bash

notify-send "Getting list of available Bluetooth devices..."

# Power on bluetooth if it's off
bluetoothctl power on

# Start scanning
bluetoothctl scan on &
scan_pid=$!
sleep 5
bluetoothctl scan off
kill $scan_pid 2>/dev/null

# Get list of available devices
device_list=$(bluetoothctl devices | awk '{for(i=3;i<=NF;i++) printf $i" "; print "- "$2}' | sed 's/ - /\t/')

# Get connected devices
connected_devices=$(bluetoothctl devices Connected)

# Check if bluetooth is enabled
bt_status=$(bluetoothctl show | grep "Powered" | awk '{print $2}')

if [[ "$bt_status" == "yes" ]]; then
    toggle="󰂲  Disable Bluetooth"
else
    toggle="󰂯  Enable Bluetooth"
fi

# Add scan option
scan_option="  Scan for Devices"

# Add connected indicator to device list
while IFS= read -r line; do
    mac=$(echo "$line" | awk '{print $NF}')
    if echo "$connected_devices" | grep -q "$mac"; then
        device_list=$(echo "$device_list" | sed "s|$line|󰂱 $line|")
    else
        device_list=$(echo "$device_list" | sed "s|$line| $line|")
    fi
done < <(bluetoothctl devices)

# Use rofi to select device
chosen_device=$(echo -e "$toggle\n$scan_option\n$device_list" | rofi -dmenu -i -selected-row 1 -p "Bluetooth Device: ")

# Get MAC address of chosen device
chosen_mac=$(echo "$chosen_device" | awk '{print $NF}')
chosen_name=$(echo "$chosen_device" | sed 's/\t.*//' | sed 's/^[󰂱 ]*//')

if [ "$chosen_device" = "" ]; then
    exit
elif [ "$chosen_device" = "󰂯  Enable Bluetooth" ]; then
    bluetoothctl power on && notify-send "Bluetooth" "Bluetooth enabled"
elif [ "$chosen_device" = "󰂲  Disable Bluetooth" ]; then
    bluetoothctl power off && notify-send "Bluetooth" "Bluetooth disabled"
elif [ "$chosen_device" = "  Scan for Devices" ]; then
    notify-send "Bluetooth" "Scanning for new devices..."

    # Scan for devices
    bluetoothctl --timeout 10 scan on

    notify-send "Bluetooth" "Scan complete! Refreshing list..."

    # Rerun the script to show updated list
    exec "$0"
else
    # Check if device is already connected
    if echo "$connected_devices" | grep -q "$chosen_mac"; then
        # Disconnect device
        bluetoothctl disconnect "$chosen_mac" && notify-send "Bluetooth" "Disconnected from $chosen_name"
    else
        # Connect to device
        success_message="You are now connected to \"$chosen_name\"."

        # Check if device is paired
        paired_devices=$(bluetoothctl devices Paired)

        if echo "$paired_devices" | grep -q "$chosen_mac"; then
            # Device is paired, just connect
            bluetoothctl connect "$chosen_mac" && notify-send "Connection Established" "$success_message"
        else
            # Device needs to be paired first
            bluetoothctl pair "$chosen_mac" && bluetoothctl trust "$chosen_mac" && bluetoothctl connect "$chosen_mac" && notify-send "Connection Established" "$success_message"
        fi
    fi
fi
