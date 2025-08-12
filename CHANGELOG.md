# Changelog

All notable changes to GEKAI DNS Optimizer will be documented in this file.

The format is based on [Keep a Changelog](https://keepachangelog.com/en/1.0.0/),
and this project adheres to [Semantic Versioning](https://semver.org/spec/v2.0.0.html).

## [Unreleased]

### Added
- Enhanced error handling for network interface detection
- Support for additional DNS providers
- Improved user feedback and progress indicators

### Changed
- Optimized DNS testing algorithm for faster results
- Enhanced compatibility with Windows 11
- Improved documentation and troubleshooting guides

### Fixed
- Resolved issue with script closing immediately on some systems
- Fixed DNS restoration problems on certain network configurations
- Corrected Turkish character encoding issues

## [2.0.0] - 2024-01-15

### Added
- **Multiple script versions** for different user needs
- **PowerShell version** with enhanced reliability
- **Ultra-simple version** for users experiencing issues
- **Comprehensive documentation** and troubleshooting guides
- **GitHub repository** with proper version control
- **Contributing guidelines** for community involvement
- **MIT License** for open-source distribution
- **Multi-language support** (Turkish and English)
- **Enhanced DNS testing** with latency measurement
- **Automatic interface detection** for various network configurations
- **Error recovery mechanisms** for failed operations
- **Progress indicators** and user feedback

### Changed
- **Complete rewrite** of all scripts for better reliability
- **Improved error handling** throughout all scripts
- **Enhanced user interface** with better visual feedback
- **Optimized performance** with faster DNS testing
- **Better compatibility** across Windows versions
- **Standardized code structure** across all scripts

### Fixed
- **Script closing immediately** issue on systems with strict security policies
- **Administrator privilege detection** problems
- **DNS application failures** on certain network interfaces
- **Character encoding issues** with Turkish characters
- **Network interface detection** failures
- **DNS restoration problems** on script exit

### Removed
- **Deprecated scripts** from previous versions
- **Unnecessary complexity** in basic versions
- **Redundant code** across different script versions

## [1.0.0] - 2024-01-10

### Added
- **Initial release** of GEKAI DNS Optimizer
- **Basic DNS switching** functionality
- **Turkish language support**
- **Simple batch script** implementation
- **Cloudflare DNS** as primary option
- **Google DNS** as secondary option
- **Automatic DNS restoration** on script exit
- **Basic error handling**
- **User-friendly interface** with colored output

### Features
- Single-click DNS optimization
- Automatic DNS server detection
- Support for Ethernet and Wi-Fi interfaces
- DNS cache clearing
- Turkish language interface
- Administrator privilege checking
- Simple progress indicators

## [0.9.0] - 2024-01-05 (Beta)

### Added
- **Beta version** for testing
- **Core functionality** implementation
- **Basic DNS switching**
- **Initial user interface**

### Known Issues
- Script may close immediately on some systems
- Limited network interface support
- No error recovery mechanisms
- Basic error handling only

---

## Versioning Scheme

- **Major version (X.0.0)**: Breaking changes, major feature additions
- **Minor version (X.Y.0)**: New features, improvements, bug fixes
- **Patch version (X.Y.Z)**: Bug fixes, small improvements, documentation updates

## Release Schedule

We aim to follow a regular release schedule:
- **Major releases**: Every 3-6 months
- **Minor releases**: Every 1-2 months
- **Patch releases**: As needed for critical bug fixes

## How to Upgrade

### From 1.x to 2.x
1. Download the new version from GitHub
2. Replace old script files with new ones
3. Review the updated documentation
4. Test the new features

### From 0.x to 1.x
1. Download version 1.0.0 or later
2. Follow the new installation instructions
3. Note that there may be breaking changes

## Support

For questions about upgrading or issues with new versions:
- Check the [troubleshooting guide](SORUN-GIDERME.md)
- Open an issue on [GitHub](https://github.com/GEKAI/GEKAI-DNS-Optimizer/issues)
- Review the [documentation](README.md)

---

**Note:** This changelog only contains changes from version 1.0.0 onwards. For earlier versions, please refer to the commit history.