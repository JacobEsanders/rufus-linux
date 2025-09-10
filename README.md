# Rufus Linux Port

A comprehensive Linux port of the popular Windows USB formatting utility Rufus, featuring both graphical and command-line interfaces.

![Build Status](https://github.com/JacobEsanders/rufus-linux/workflows/Build%20and%20Test/badge.svg)
[![License: GPL v3](https://img.shields.io/badge/License-GPLv3-blue.svg)](https://www.gnu.org/licenses/gpl-3.0)
[![GitHub release](https://img.shields.io/github/release/JacobEsanders/rufus-linux.svg)](https://github.com/JacobEsanders/rufus-linux/releases)

## 🎯 Overview

This project brings the excellent Rufus user experience to Linux systems, providing reliable USB drive formatting and ISO/image writing capabilities that Linux users have been requesting for years.

### 🌟 Key Features

- **🖥️ GTK GUI** - Modern interface closely matching the original Windows Rufus
- **💻 CLI Interface** - Full command-line support for automation and scripting
- **🛡️ Safety First** - Multiple protection layers prevent accidental data loss
- **🐧 Linux Native** - Uses standard Linux tools and follows best practices
- **📦 Cross-Distribution** - Works on Ubuntu, Fedora, Arch, and more

## ✨ Features

### 🖥️ Graphical Interface (GTK)
- **Modern GUI** closely matching the original Windows Rufus interface
- **Device Selection** with detailed drive information and safety indicators
- **Filesystem Support**: FAT32, NTFS, ext2, ext3, ext4
- **Volume Labeling** with validation and suggestions
- **ISO/Image Browser** with file type filters (ISO, IMG)
- **Real-time Progress** tracking with detailed logging
- **Multi-threaded Operations** keeping the UI responsive
- **Safety Confirmations** preventing accidental data loss

### 💻 Command-Line Interface
- **Full CLI** support for automation and scripting
- **Batch Operations** for system administrators
- **Pipeline-friendly** output and error handling
- **All GUI features** available from command line

### 🛡️ Safety Features
- **Removable Device Detection** - only operates on safe targets
- **Comprehensive Warnings** before destructive operations
- **Device Information** display (size, type, USB/removable status)
- **Input Validation** and error handling throughout

## 📦 Quick Start

### Ubuntu/Debian
```bash
# Install dependencies
sudo apt-get install build-essential pkg-config libgtk-3-dev dosfstools ntfs-3g e2fsprogs

# Clone and build
git clone https://github.com/JacobEsanders/rufus-linux.git
cd rufus-linux
make

# Launch GUI (requires root for device access)
sudo ./rufus-linux-gui

# Or use CLI
sudo ./rufus-linux --list
sudo ./rufus-linux --device /dev/sdb --filesystem fat32 --label "MYUSB"
```

### Fedora/Red Hat
```bash
sudo dnf install gcc pkg-config gtk3-devel dosfstools ntfs-3g e2fsprogs
git clone https://github.com/JacobEsanders/rufus-linux.git
cd rufus-linux && make && sudo ./rufus-linux-gui
```

### Arch Linux
```bash
sudo pacman -S gcc pkg-config gtk3 dosfstools ntfs-3g e2fsprogs
git clone https://github.com/JacobEsanders/rufus-linux.git
cd rufus-linux && make && sudo ./rufus-linux-gui
```

## 🖼️ Screenshots

*GUI screenshots would go here showing the interface in action*

## 🧪 Compatibility

### ✅ Tested Distributions
- **Ubuntu** 20.04, 22.04, 24.04
- **Debian** 11, 12
- **Fedora** 38, 39, 40
- **Arch Linux** (current)
- **Linux Mint** 21+
- **openSUSE** Tumbleweed

### ✅ Hardware Compatibility
- **USB 2.0/3.0** flash drives (1GB - 256GB tested)
- **SD cards** via USB adapters
- **Multiple vendors** (SanDisk, Kingston, Samsung, PNY, etc.)

### ✅ Filesystem Support
- **FAT32** - Universal compatibility
- **NTFS** - Windows compatibility  
- **ext2/3/4** - Native Linux filesystems

## 🏗️ Architecture

### Windows API Compatibility Layer
Clean abstraction layer (`linux_compat.c/h`) that translates Windows operations to Linux equivalents:
- **File Operations**: `CreateFile` → `open()` with proper flags
- **Device Control**: `DeviceIoControl` → Linux `ioctl()` operations
- **Device Enumeration**: Windows APIs → Linux sysfs parsing
- **Error Handling**: Windows error codes → Linux errno translation

### Modern Linux Integration
- Uses Linux sysfs (`/sys/block`) for device detection
- Integrates with system formatting tools (`mkfs.*`)
- Follows XDG standards for desktop integration
- Proper privilege handling and user feedback

## 📋 Usage Examples

### GUI Interface
```bash
# Launch with root privileges
sudo ./rufus-linux-gui
```

### CLI Operations
```bash
# List all available drives
sudo ./rufus-linux --list

# Format USB drive as FAT32
sudo ./rufus-linux --device /dev/sdb --filesystem fat32 --label "BACKUP"

# Write Ubuntu ISO to USB
sudo ./rufus-linux --device /dev/sdb --image ubuntu-22.04.iso

# Format with confirmation skip (dangerous!)
sudo ./rufus-linux --device /dev/sdb --filesystem ntfs --yes

# Show help
./rufus-linux --help
```

## 🔧 Building from Source

### Prerequisites
- GCC compiler
- pkg-config
- GTK 3.0 development libraries
- Standard Linux development tools

### Build Steps
```bash
git clone https://github.com/JacobEsanders/rufus-linux.git
cd rufus-linux

# Install dependencies (choose your distro)
make deps-ubuntu    # Ubuntu/Debian
# make deps-fedora  # Fedora/Red Hat  
# make deps-arch    # Arch Linux

# Build
make              # Build both CLI and GUI
# make cli        # CLI only
# make gui        # GUI only

# Test
./rufus-linux --version
```

## 🤝 Contributing

We welcome contributions! See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

### Quick Contribution Guide
1. Fork the repository
2. Create a feature branch
3. Make your changes following our coding standards
4. Test on multiple distributions if possible
5. Submit a pull request with clear description

### Areas We Need Help With
- [ ] Testing on more Linux distributions
- [ ] Additional filesystem support (exFAT, UDF)
- [ ] Translations and internationalization
- [ ] Performance optimizations
- [ ] Documentation improvements

## 🐛 Issues & Support

- **Bug Reports**: [GitHub Issues](https://github.com/JacobEsanders/rufus-linux/issues)
- **Feature Requests**: [GitHub Issues](https://github.com/JacobEsanders/rufus-linux/issues)
- **Discussions**: [GitHub Discussions](https://github.com/JacobEsanders/rufus-linux/discussions)

## 📈 Roadmap

### v1.1 (Next Release)
- [ ] exFAT filesystem support
- [ ] Enhanced progress reporting
- [ ] Device health checking
- [ ] Persistent user settings

### v1.2+ (Future)
- [ ] Multi-language support
- [ ] Qt interface option for KDE
- [ ] AppImage packaging
- [ ] Bad block detection
- [ ] Image verification

## 🔒 Safety & Security

This application requires root privileges for device access. Built-in protections include:
- **Device validation** - ensures target is a safe removable device
- **User confirmation** - requires explicit approval for destructive operations
- **Error recovery** - graceful handling of unexpected conditions
- **Input sanitization** - validates all user inputs

⚠️ **Always verify the target device before proceeding with any operation!**

## 🤝 Relationship to Original Rufus

This is an **independent Linux port** inspired by the excellent Windows utility [Rufus](https://rufus.ie) by Pete Batard. While not officially affiliated, it:
- Maintains the same user experience philosophy
- Preserves the interface design and workflow  
- Follows the same safety practices
- Respects the GPL v3+ license

We hope this demonstrates the value of Linux support and may inspire official cross-platform development.

## 📄 License

GNU General Public License v3.0 - see [LICENSE](LICENSE) file for details.

## 🙏 Acknowledgments

- **Pete Batard** - Creator of the original Rufus utility
- **GTK Development Team** - Excellent GUI framework
- **Linux Community** - Robust ecosystem enabling this project
- **Contributors** - Everyone who has helped test and improve this project

---

⭐ **Star this project if it helps you!** 

*Making reliable USB formatting available to Linux users everywhere.* 🐧
