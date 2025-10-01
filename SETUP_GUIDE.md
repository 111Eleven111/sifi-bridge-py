# SiFi BioPoint CLI Tool Setup and Usage Guide

#### 1. Installed SiFi Bridge CLI Tool
- Download version 1.0.0 for ARM64 Mac (Apple Silicon)
- Install to `~/bin/sifibridge`
- Ensured version compatibility with Python package (both 1.0.x)

```bash
# Manual installation
curl -L -o ~/bin/sifibridge.tar.gz "https://github.com/SiFiLabs/sifi-bridge-pub/releases/download/1.0.0/sifibridge-1.0.0-aarch64-apple-darwin.tar.gz"
cd ~/bin && tar -xzf sifibridge.tar.gz
mv sifibridge-1.0.0-aarch64-apple-darwin/sifibridge .
chmod +x sifibridge
```

### Prerequisites:
1. ✅ SiFi Bridge CLI installed (`~/bin/sifibridge`)
2. ✅ Python package installed (`sifi_bridge_py`)

### Version Compatibility:
- ✅ Python package: `sifi_bridge_py 1.0.2`
- ✅ CLI tool: `sifi-bridge 1.0.0`
- These versions are compatible (same major.minor version)

## Files Created:
- `working_download_memory.py` - Complete working example with proper error handling
- `~/bin/sifibridge` - CLI tool executable