#!/usr/bin/env python3
"""
Script to download and install the SiFi Bridge CLI tool.
"""

import sys
import os
sys.path.append(os.path.join(os.path.dirname(__file__), 'sifi_bridge_py'))

from sifi_bridge_py.utils import get_sifi_bridge

def main():
    # Create a local bin directory if it doesn't exist
    bin_dir = os.path.expanduser("~/bin")
    if not os.path.exists(bin_dir):
        os.makedirs(bin_dir)
        print(f"Created directory: {bin_dir}")
    
    try:
        print("Downloading SiFi Bridge CLI...")
        executable_path = get_sifi_bridge(bin_dir)
        print(f"Successfully downloaded SiFi Bridge CLI to: {executable_path}")
        
        # Make it executable
        os.chmod(executable_path, 0o755)
        
        print(f"\nTo use the CLI tool globally, add {bin_dir} to your PATH:")
        print(f"echo 'export PATH=\"{bin_dir}:$PATH\"' >> ~/.zshrc")
        print("source ~/.zshrc")
        
        print(f"\nAlternatively, you can specify the full path when creating SifiBridge:")
        print(f"sb = sbp.SifiBridge(exec_path='{executable_path}')")
        
        return executable_path
        
    except Exception as e:
        print(f"Error downloading SiFi Bridge CLI: {e}")
        return None

if __name__ == "__main__":
    main()