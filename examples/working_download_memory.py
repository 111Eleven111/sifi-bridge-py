#!/usr/bin/env python3
"""
Working example for SiFi BioPoint memory download.

This example demonstrates proper usage with version 1.0.0 of both the Python package and CLI.
"""

import sifi_bridge_py as sbp
import logging
import time
import os

def main():
    print("=== SiFi BioPoint Memory Download ===")
    print("IMPORTANT: BioPoint devices connect via Bluetooth Low Energy (BLE), NOT USB!")
    print("1. Make sure your BioPoint device is powered ON")
    print("2. Enable Bluetooth on your Mac")
    print("3. The device should be discoverable")
    print("4. Do NOT pair the device in macOS Bluetooth settings!")
    print()
    
    # Path to sifibridge CLI
    sifibridge_path = os.path.expanduser("~/bin/sifibridge")
    
    if not os.path.exists(sifibridge_path):
        print(f"❌ SiFi Bridge CLI not found at: {sifibridge_path}")
        print("Please ensure you have installed the sifibridge CLI tool.")
        print("Version 1.0.0 is required to match the Python package.")
        return
    
    try:
        # Create SifiBridge instance with explicit path
        print(f"Initializing SiFi Bridge with CLI at: {sifibridge_path}")
        sb = sbp.SifiBridge(exec_path=sifibridge_path)
        print("✅ SiFi Bridge initialized successfully!")
        
        # List available BLE devices
        print("\n=== Scanning for BLE devices ===")
        devices = sb.list_devices(sbp.sifi_bridge.ListSources.BLE)
        print(f"Found devices: {devices}")
        
        found_devices = devices.get('found_devices', [])
        if not found_devices:
            print("❌ No BLE devices found!")
            print("Troubleshooting:")
            print("- Ensure BioPoint is powered ON")
            print("- Check that Bluetooth is enabled on your Mac") 
            print("- Make sure the device is in pairing/discoverable mode")
            print("- Try moving closer to the device")
            print("- You can also try connecting manually by device name")
            print("  Available types: BioPoint_v1_1, BioPoint_v1_2, BioPoint_v1_3")
        
        # Try to connect to BioPoint
        print(f"\n=== Attempting to connect to BioPoint ===")
        device_types = [
            sbp.sifi_bridge.DeviceType.BIOPOINT_V1_3,
            sbp.sifi_bridge.DeviceType.BIOPOINT_V1_2,
            sbp.sifi_bridge.DeviceType.BIOPOINT_V1_1
        ]
        
        connected = False
        for device_type in device_types:
            print(f"Trying to connect to {device_type.value}...")
            if sb.connect(device_type):
                print(f"✅ Connected to {device_type.value}!")
                connected = True
                break
            time.sleep(1)
        
        if not connected:
            print("❌ Failed to connect to any BioPoint device!")
            print("Make sure your device is powered on and in range.")
            return
        
        # Show device information
        device_info = sb.show()
        print(f"Device info: {device_info}")
        
        # Start memory download
        print("\n=== Starting memory download ===")
        kb = sb.start_memory_download(show_progress=True)
        print(f"Starting memory download for {kb} KB")
        
        if kb <= 0:
            print("❌ No data to download or error occurred")
            if kb == -2:
                print("Device not connected properly")
            return
        
        # Download data
        ecg_data = []
        pkt_number = 0
        t0 = time.time()
        
        print("Downloading data... (press Ctrl+C to stop)")
        
        while True:
            try:
                data = sb.get_data()
                pkt_number += 1
                
                if data.get("status") == "MemoryDownloadCompleted":
                    print("✅ Memory download completed!")
                    break
                elif data.get("packet_type") == "ecg":
                    ecg_data.extend(data["data"]["ecg"])
                    if pkt_number % 100 == 0:  # Progress update every 100 packets
                        print(f"Downloaded {pkt_number} packets, {len(ecg_data)} ECG samples...")
                        
            except KeyboardInterrupt:
                print("\n⚠️  Download interrupted by user")
                break
            except Exception as e:
                print(f"Error during download: {e}")
                break
        
        dt = time.time() - t0
        print(f"\n=== Download Statistics ===")
        print(f"Download throughput: {pkt_number*227 / (1000*dt):.2f} kBps")
        print(f"Downloaded {len(ecg_data)} samples of ECG in {dt:.2f} seconds")
        
        # Disconnect
        print("\n=== Disconnecting ===")
        sb.disconnect()
        print("✅ Disconnected from device")
        
    except FileNotFoundError:
        print(f"❌ SiFi Bridge CLI not found at: {sifibridge_path}")
        print("Please ensure you have installed the sifibridge CLI tool.")
        print("You can download it from: https://github.com/SiFiLabs/sifi-bridge-pub/releases")
    except Exception as e:
        print(f"❌ Error: {e}")
        import traceback
        traceback.print_exc()


if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO)
    main()