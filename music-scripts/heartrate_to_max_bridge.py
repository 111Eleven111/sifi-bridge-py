import time
import random
import sifi_bridge_py as sbp
import logging
import time
import os
import csv

from datetime import datetime
from sifi_bridge_py.sifi_bridge import DeviceType, ListSources
from pythonosc import udp_client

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

def collect_biopoint_data(duration_seconds=30):
    """Collect real-time data from BioPoint and save to CSV"""
    
    sifibridge_path = os.path.expanduser("~/bin/sifibridge")
    output_dir = "biopoint_data"
    os.makedirs(output_dir, exist_ok=True)
    
    # Initialize OSC client for Max/MSP    
    osc_client = udp_client.SimpleUDPClient("127.0.0.1", 5005)
    print("✅ OSC client ready (localhost:5005)")
    
    try:
        # Connect to BioPoint
        print("Connecting to BioPoint...")
        sb = sbp.SifiBridge(exec_path=sifibridge_path)
        
        # Find and connect to device
        devices = sb.list_devices(ListSources.BLE)
        biopoint_found = any('BioPoint' in str(device) for device in devices.get('found_devices', []))
        
        if not biopoint_found:
            print("❌ No BioPoint device found!")
            return
        
        # Connect to BioPoint
        if sb.connect(DeviceType.BIOPOINT_V1_3):
            print("✅ Connected to BioPoint_v1_3!")
        else:
            print("❌ Failed to connect to BioPoint")
            return
        
        # Configure all channels
        print("Configuring BioPoint channels...")
        sb.set_channels(ecg=True, emg=False, eda=False, imu=False, ppg=False)
        
        # Start acquisition
        print(f"Starting data collection for {duration_seconds} seconds...")
        start_response = sb.start()
        if not start_response:
            print("❌ Failed to start data acquisition")
            return
        
        print("✅ Data acquisition started!")
        print("Collecting data... (press Ctrl+C to stop early)")
        
        start_time = time.time()
        packet_count = 0
        data_counts = {'ecg': 0, 'emg': 0, 'eda': 0, 'imu': 0, 'ppg': 0}
        
        try:
            while time.time() - start_time < duration_seconds:
                data = sb.get_data()
                packet_count += 1
                packet_type = data.get("packet_type")
                
                # Process ECG data
                if packet_type == "ecg" and "data" in data:
                    ecg_values = data["data"]["ecg"]
                    for value in ecg_values:
                        osc_client.send_message("/ecg", float(value))
                    
                    data_counts['ecg'] += len(ecg_values)
                
                # Progress update every 100 packets
                if packet_count % 100 == 0:
                    elapsed = time.time() - start_time
                    print(f"Progress: {elapsed:.1f}s - ECG:{data_counts['ecg']}, EMG:{data_counts['emg']}, EDA:{data_counts['eda']}")
                    
        
        except KeyboardInterrupt:
            print("\n⚠️ Data collection interrupted by user")
        
        finally:
            # Stop acquisition
            print("Stopping data acquisition...")
            sb.stop()
            time.sleep(1)
            
            # Disconnect
            sb.disconnect()
            
            # Summary
            print(f"\n✅ Data collection complete!")
            print(f"Duration: {time.time() - start_time:.1f} seconds")
            print(f"Packets processed: {packet_count}")
            print(f"Data collected:")
            for data_type, count in data_counts.items():
                if count > 0:
                    print(f"  - {data_type.upper()}: {count} samples")
    
    except Exception as e:
        print(f"❌ Error: {e}")
        import traceback
        traceback.print_exc()

def main():
    print("=== BioPoint Data Collection ===")
    collect_biopoint_data(duration_seconds=30)

if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO)
    main()
