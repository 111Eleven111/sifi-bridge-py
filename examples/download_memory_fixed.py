#!/usr/bin/env python3
"""
Modified download_memory.py example that shows proper usage and troubleshooting.

Key changes:
1. Uses explicit path to sifibridge CLI
2. Shows how to list available devices
3. Better error handling and connection troubleshooting
4. Explains BLE connection requirements
"""

import sifi_bridge_py as sbp
import logging
import time
import os

from sifi_bridge_py.sifi_bridge import DeviceType, ListSources


def main():
    # Path to sifibridge CLI (adjust if needed)
    sifibridge_path = os.path.expanduser("~/bin/sifibridge")
    
    print("=== SiFi BioPoint Connection Guide ===")
    print("IMPORTANT: BioPoint devices connect via Bluetooth Low Energy (BLE), NOT USB!")
    print("1. Make sure your BioPoint device is powered ON")
    print("2. Enable Bluetooth on your Mac")
    print("3. The device should be discoverable (usually shows as 'BioPoint_v1_x')")
    print("4. Do NOT pair the device in macOS Bluetooth settings!")
    print()
    
    try:
        # Create SifiBridge instance with explicit path
        print(f"Initializing SiFi Bridge with CLI at: {sifibridge_path}")
        sb = sbp.SifiBridge(exec_path=sifibridge_path)
        print("✅ SiFi Bridge initialized successfully!")
        
        # List available BLE devices
        print("\n=== Scanning for BLE devices ===")
        try:
            devices = sb.list_devices(ListSources.BLE)
            print(f"Found devices: {devices}")
            
            found_devices = devices.get('found_devices', [])
            if not found_devices:
                print("❌ No BLE devices found!")
                print("Troubleshooting:")
                print("- Ensure BioPoint is powered ON")
                print("- Check that Bluetooth is enabled on your Mac") 
                print("- Make sure the device is in pairing/discoverable mode")
                print("- Try moving closer to the device")
                return
                
        except Exception as e:
            print(f"Error listing devices: {e}")
            print("This might be a permissions issue. Try running with sudo or check Bluetooth permissions.")
            return
        
        # Try to connect to BioPoint v1.3 (adjust version as needed)
        print(f"\n=== Attempting to connect to {DeviceType.BIOPOINT_V1_3.value} ===")
        connection_attempts = 0
        max_attempts = 10
        
        while not sb.connect(DeviceType.BIOPOINT_V1_3) and connection_attempts < max_attempts:
            connection_attempts += 1
            print(f"Connection attempt {connection_attempts}/{max_attempts}...")
            time.sleep(2)
        
        if connection_attempts >= max_attempts:
            print("❌ Failed to connect after maximum attempts!")
            print("Try connecting to a different BioPoint version:")
            for device_type in [DeviceType.BIOPOINT_V1_1, DeviceType.BIOPOINT_V1_2, DeviceType.BIOPOINT_V1_4]:
                print(f"   sb.connect({device_type})")
            return
        
        print("✅ Connected to BioPoint!")
        
        # Show device information
        device_info = sb.show()
        print(f"Device info: {device_info}")
        
        # Start memory download
        print("\n=== Starting memory download ===")
        kb = sb.start_memory_download(True)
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