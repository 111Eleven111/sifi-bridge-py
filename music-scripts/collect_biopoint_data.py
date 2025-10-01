#!/usr/bin/env python3
"""
Real-time BioPoint data collection with CSV export

This script connects to your BioPoint device and:
1. Collects real-time ECG, EMG, EDA, IMU, and PPG data
2. Saves all data to CSV files
3. Optionally sends data to Max/MSP via OSC
"""

import time
import sifi_bridge_py as sbp
import logging
import os
import csv
from datetime import datetime
from sifi_bridge_py.sifi_bridge import DeviceType, ListSources

# Try to import OSC (optional)
try:
    from pythonosc import udp_client
    OSC_AVAILABLE = True
except ImportError:
    OSC_AVAILABLE = False

def collect_biopoint_data(duration_seconds=30):
    """Collect real-time data from BioPoint and save to CSV"""
    
    sifibridge_path = os.path.expanduser("~/bin/sifibridge")
    output_dir = "biopoint_data"
    os.makedirs(output_dir, exist_ok=True)
    
    # Initialize OSC client for Max/MSP (optional)
    osc_client = None
    if OSC_AVAILABLE:
        try:
            from pythonosc import udp_client
            osc_client = udp_client.SimpleUDPClient("127.0.0.1", 5005)
            print("✅ OSC client ready (localhost:5005)")
        except:
            print("⚠️ OSC client failed to initialize")
    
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
        sb.set_channels(ecg=True, emg=True, eda=True, imu=True, ppg=True)
        
        # Create CSV files
        timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
        csv_files = {}
        csv_writers = {}
        
        # ECG CSV
        ecg_file = open(f"{output_dir}/ecg_{timestamp}.csv", 'w', newline='')
        csv_files['ecg'] = ecg_file
        csv_writers['ecg'] = csv.writer(ecg_file)
        csv_writers['ecg'].writerow(['timestamp', 'ecg_value'])
        
        # EMG CSV
        emg_file = open(f"{output_dir}/emg_{timestamp}.csv", 'w', newline='')
        csv_files['emg'] = emg_file
        csv_writers['emg'] = csv.writer(emg_file)
        csv_writers['emg'].writerow(['timestamp', 'emg_value'])
        
        # EDA CSV
        eda_file = open(f"{output_dir}/eda_{timestamp}.csv", 'w', newline='')
        csv_files['eda'] = eda_file
        csv_writers['eda'] = csv.writer(eda_file)
        csv_writers['eda'].writerow(['timestamp', 'eda_value'])
        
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
                current_time = time.time()
                
                packet_type = data.get("packet_type")
                
                # Process ECG data
                if packet_type == "ecg" and "data" in data:
                    ecg_values = data["data"]["ecg"]
                    for value in ecg_values:
                        csv_writers['ecg'].writerow([current_time, value])
                        if osc_client:
                            osc_client.send_message("/ecg", float(value))
                    data_counts['ecg'] += len(ecg_values)
                
                # Process EMG data
                elif packet_type == "emg" and "data" in data:
                    emg_values = data["data"]["emg"]
                    for value in emg_values:
                        csv_writers['emg'].writerow([current_time, value])
                        if osc_client:
                            osc_client.send_message("/emg", float(value))
                    data_counts['emg'] += len(emg_values)
                
                # Process EDA data
                elif packet_type == "eda" and "data" in data:
                    eda_values = data["data"]["eda"]
                    for value in eda_values:
                        csv_writers['eda'].writerow([current_time, value])
                        if osc_client:
                            osc_client.send_message("/eda", float(value))
                    data_counts['eda'] += len(eda_values)
                
                # Progress update every 100 packets
                if packet_count % 100 == 0:
                    elapsed = time.time() - start_time
                    print(f"Progress: {elapsed:.1f}s - ECG:{data_counts['ecg']}, EMG:{data_counts['emg']}, EDA:{data_counts['eda']}")
                    
                    # Flush CSV files
                    for file_obj in csv_files.values():
                        file_obj.flush()
        
        except KeyboardInterrupt:
            print("\n⚠️ Data collection interrupted by user")
        
        finally:
            # Stop acquisition
            print("Stopping data acquisition...")
            sb.stop()
            time.sleep(1)
            
            # Close CSV files
            for file_obj in csv_files.values():
                file_obj.close()
            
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
            
            print(f"\nCSV files saved in: {output_dir}/")
            for filename in os.listdir(output_dir):
                if filename.endswith('.csv') and timestamp in filename:
                    file_path = os.path.join(output_dir, filename)
                    file_size = os.path.getsize(file_path)
                    print(f"  - {filename} ({file_size} bytes)")
    
    except Exception as e:
        print(f"❌ Error: {e}")
        import traceback
        traceback.print_exc()

if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO)
    
    print("=== BioPoint Real-Time Data Collection ===")
    print("This will collect ECG, EMG, and EDA data from your BioPoint device")
    
    # Ask for duration (with default)
    try:
        duration_input = input("Enter collection duration in seconds (default 30): ").strip()
        duration = int(duration_input) if duration_input.isdigit() else 30
    except:
        duration = 30  # Default if running non-interactively
    
    collect_biopoint_data(duration_seconds=duration)