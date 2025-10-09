import time
import random
from pythonosc import udp_client

def generate_dummy_data():
    # Max/MSP: use udpreceive on the same port (e.g., 5005)
    client = udp_client.SimpleUDPClient("127.0.0.1", 5005)
    ecg = 80.0  # Initial dummy heart rate value
    
    while True:
        # Example feature values
        # Min: -0.00659335, Max: 0.00229514
        
        # coin flip
        if random.random() < 0.5:
            ecg = ecg + 2
        else:
            ecg = ecg - 2

        # Send OSC messages
        client.send_message("/ecg", ecg)  # Scale for visibility

        print(f"Sent: ecg={ecg:.8f}")
        time.sleep(4000 / 1000)  # Simulate 4 seconds interval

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

if __name__ == '__main__':
    # file_path = 'BioPointFingerExample/FingerExample_ecg.csv'
    # min_val, max_val = check_min_max(file_path)
    # print(f"Min: {min_val}, Max: {max_val}") # Min: -0.00659335, Max: 0.00229514
    generate_dummy_data()
