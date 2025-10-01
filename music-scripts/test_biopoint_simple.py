#!/usr/bin/env python3
"""
Simple test script to verify BioPoint connection and generate CSV data
"""

import time
import sifi_bridge_py as sbp
import logging
import os
import csv
from datetime import datetime
from sifi_bridge_py.sifi_bridge import DeviceType, ListSources

def test_biopoint_connection():
    """Test connection to BioPoint device"""
    sifibridge_path = os.path.expanduser("~/bin/sifibridge")
    
    if not os.path.exists(sifibridge_path):
        print(f"❌ SiFi Bridge CLI not found at: {sifibridge_path}")
        return False
    
    try:
        print(f"Initializing SiFi Bridge...")
        sb = sbp.SifiBridge(exec_path=sifibridge_path)
        print("✅ SiFi Bridge initialized!")
        
        # List available BLE devices
        print("Scanning for BLE devices...")
        devices = sb.list_devices(ListSources.BLE)
        print(f"Found devices: {devices}")
        
        # Try to connect
        device_types = [DeviceType.BIOPOINT_V1_3, DeviceType.BIOPOINT_V1_2, DeviceType.BIOPOINT_V1_1]
        
        for device_type in device_types:
            print(f"Trying {device_type.value}...")
            if sb.connect(device_type):
                print(f"✅ Connected to {device_type.value}!")
                
                # Get device info
                info = sb.show()
                print(f"Device info: {info}")
                
                # Disconnect
                sb.disconnect()
                return True
            time.sleep(1)
        
        print("❌ No BioPoint devices found or unable to connect")
        return False
        
    except Exception as e:
        print(f"❌ Error: {e}")
        return False

def create_dummy_csv():
    """Create dummy CSV file with sample BioPoint data"""
    print("Creating dummy CSV file with sample data...")
    
    timestamp = datetime.now().strftime("%Y%m%d_%H%M%S")
    filename = f"biopoint_ecg_dummy_{timestamp}.csv"
    
    with open(filename, 'w', newline='') as csvfile:
        writer = csv.writer(csvfile)
        writer.writerow(['timestamp', 'ecg_value'])  # Header
        
        # Generate 100 dummy ECG samples
        start_time = time.time()
        for i in range(100):
            # Simulate realistic ECG values
            import random
            ecg_value = random.uniform(-0.00659335, 0.00229514)
            timestamp = start_time + (i * 0.002)  # 500 Hz sampling
            writer.writerow([timestamp, ecg_value])
    
    print(f"✅ Created dummy CSV file: {filename}")
    return filename

def main():
    print("=== BioPoint Connection Test ===")
    
    # Test connection
    connected = test_biopoint_connection()
    
    if not connected:
        print("\nNo BioPoint device connected. Creating dummy data instead...")
        create_dummy_csv()
    
    print("\n=== Test Complete ===")

if __name__ == "__main__":
    logging.basicConfig(level=logging.INFO)
    main()