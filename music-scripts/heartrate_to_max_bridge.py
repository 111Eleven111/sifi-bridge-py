import time
import random
import sifi_bridge_py as sbp
import logging
import time
import os

from pythonosc import udp_client
from sifi_bridge_py.sifi_bridge import DeviceType, ListSources

def generate_dummy_data():
    # Max/MSP: use udpreceive on the same port (e.g., 5005)
    client = udp_client.SimpleUDPClient("127.0.0.1", 5005)

    while True:
        # Example feature values
        # Min: -0.00659335, Max: 0.00229514
        ecg = random.uniform(-0.00659335, 0.00229514)

        # Send OSC messages
        client.send_message("/ecg", ecg)

        print(f"Sent: ecg={ecg:.8f}")
        time.sleep(0.5)

def check_min_max(file_path):
    # Read the file and extract values
    with open(file_path, 'r') as file:
        lines = file.readlines()

    min_val = float('inf')
    max_val = float('-inf')

    # remove first line (header)
    lines = lines[1:]

    # process each line
    for line in lines:
        time, value = line.strip().split(',')
        value = float(value)
        if value < min_val:
            min_val = value
        if value > max_val:
            max_val = value

    return min_val, max_val

def main():
    # Path to sifibridge CLI (adjust if needed)
    sifibridge_path = os.path.expanduser("~/bin/sifibridge")
    print(f"Using SiFi Bridge CLI at: {sifibridge_path}")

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
        
        # Start memory download to CSV
        OUTPUT_DIR = "./"
        while not sb.connect(DeviceType.BIOPOINT_V1_3):
            continue

        kb = sb.start_memory_download(show_progress=True)
        print(f"Start memory download for {kb} KB")

        while True:
            data = sb.get_data()

            if data["status"] == "MemoryDownloadCompleted":
                break

        print("Finished downloading device memory:")
        for f in os.listdir(OUTPUT_DIR):
            if f.endswith(".csv"):
                print(f"{f}")
        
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
