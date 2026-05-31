# 🎥 comp

> A ultra-fast, hardware-accelerated, smart video compression command-line tool.

`comp` is a command-line utility that wrapper-optimizes `ffmpeg` to compress video files as quickly and efficiently as possible. It automatically detects the best hardware acceleration available on your machine (NVIDIA GPU, AMD GPU/VAAPI, AMD AMF) and falls back to highly optimized multi-threaded CPU encoding when a GPU isn't available or doesn't support the profile.

---

## ✨ Features

- **🚀 Automated GPU Acceleration:** Detects and tests NVIDIA (`nvenc`), AMD (`vaapi`), and AMD AMF (`amf`) automatically on the fly.
- **⚡ Adaptive Fallback:** Seamlessly drops back to optimized multi-core CPU encoding (`libx264` with `veryfast` preset) if hardware encoding fails or is unsupported.
- **🔇 Visual-Lossless Audio:** Copies audio streams directly without re-encoding to preserve sound quality and save CPU cycles.
- **🎯 Intelligent Naming:** Automatically names the output video with a trailing underscore (e.g., `video.mp4` $\rightarrow$ `video_.mp4`), matching the same format/extension.
- **🔧 Full Control:** Customize framerate (`-r`) and quality (`-q` via CRF) whenever you need to, otherwise it defaults to highly optimized, visually-lossless settings.

---

## 📥 Installation

### 1. Clone the repository
```bash
git clone https://github.com/yourusername/comp.git
cd comp
```

### 2. Make the script executable
```bash
chmod +x comp
```

### 3. Add to your PATH
To run `comp` from anywhere, either link it or copy it into your local binary folder:

```bash
mkdir -p ~/.local/bin
ln -sf "$(pwd)/comp" ~/.local/bin/comp
```

Ensure `~/.local/bin` is in your environment `PATH` (typically loaded in `~/.bashrc` or `~/.zshrc`):
```bash
export PATH="$HOME/.local/bin:$PATH"
```

---

## 🚀 Usage & Examples

Run `comp --help` or `comp -h` at any time to view the interactive help menu.

### Basic Compression
Compresses a video to 30fps while preserving the original visual quality:
```bash
comp video.mkv
# Output: video_.mkv
```

### Specify Framerate
Forces the output framerate to 24fps:
```bash
comp -r 24 lecture.mp4
# Output: lecture_.mp4
```

### Specify Quality (CRF)
Compresses a video with custom quality (CRF value of 23 for smaller size):
```bash
comp -q 23 gaming_clip.mkv
# Output: gaming_clip_.mkv
```

### Full Custom Options
Custom framerate and quality settings combined:
```bash
comp -r 60 -q 20 vlog.mp4
# Output: vlog_.mp4
```

---

## 📊 CRF Quality Guide

| CRF Value | Quality Level | Best For |
|---|---|---|
| **0** | Lossless | Archiving raw footage (huge file size) |
| **15–18** *(Default)* | Visually Lossless | Standard storage & sharing without loss |
| **19–23** | Great | High-quality streaming, screencasts |
| **24–28** | Good | Compact archiving, massive space savings |
| **29–51** | Low | High-compression sharing on chat apps |

---

## 🛠️ How It Works Under The Hood

1. **Hardware Assessment:** The tool inspects available `ffmpeg` decoders/encoders and tests VAAPI profiles to ensure actual hardware compatibility (prevents driver mismatch failures).
2. **Speed-First Pipeline:** 
   - **NVIDIA GPU:** Uses CUDA and `h264_nvenc` with a high-quality variable bitrate.
   - **AMD GPU:** Uses VAAPI via `/dev/dri/renderD128` (or D129) with H.264 profile optimization.
   - **Multi-Core CPU:** Uses all available threads detected via `nproc` running H.264 `veryfast` compression.
3. **No-touch Copy:** Audio tracks are mapped directly using `-c:a copy` to completely bypass audio re-encoding, preserving exact original fidelity.
