import time
import random
from pythonosc import udp_client

def main():
    # Max/MSP: use udpreceive on the same port (e.g., 5005)
    client = udp_client.SimpleUDPClient("127.0.0.1", 5005)
    ecg = 80.0  # Initial dummy heart rate value
    peak = False

    while True:
        # recive heart rate from SiFi-Bridge
        # Here we simulate it with random changes
        if random.random() < 0.5:
            ecg += 2
        else:
            ecg -= 2

        ecg = max(0, ecg)  # Ensure non-negative

        # Simulate peak detection
        # check if ecg is at a certain threshold
        if ecg >= 100:
            peak = True
        else:
            peak = False
        
        # Send OSC messages
        if peak:
            client.send_message("/ecg", True)  # Peak value
        else:
            client.send_message("/ecg", False)  # Normal value


if __name__ == "__main__":
    main()
