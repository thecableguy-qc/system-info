# TV System Monitor

A comprehensive Android application designed specifically for Google TV that displays real-time system information including RAM usage, disk space, CPU metrics, hardware specifications, and running processes.

## Features

### System Monitoring
- **RAM Information**: Total, free, and used memory with usage percentage
- **Storage Information**: Total and available disk space with usage metrics
- **Device Information**: Device model, Android version, and kernel details
- **Running Processes**: List of active applications with memory consumption
- **Real-time Updates**: Automatic refresh every 5 seconds

### Google TV Optimized
- **TV-First Interface**: Large fonts and high contrast for viewing from distance
- **D-pad Navigation**: Full support for TV remote navigation
- **Focus Management**: Clear visual focus indicators for TV interface
- **Landscape Orientation**: Optimized for TV screen layout
- **Leanback Support**: Appears in Android TV launcher

## Technical Specifications

### Platform Support
- **Target**: Android TV / Google TV devices
- **Framework**: Flutter 3.32.8+
- **Minimum Android**: API level varies by dependencies
- **Architecture**: ARM64, ARMv7, x86_64

### Dependencies
- `device_info_plus`: Hardware and OS information
- `system_info2`: Memory and system metrics
- `path_provider`: Storage path access
- `shared_preferences`: Settings persistence

## Installation

### Prerequisites
- Flutter SDK installed and configured
- Android SDK with TV platform support
- Android TV device or emulator for testing

### Build Commands
```bash
# Get dependencies
flutter pub get

# Build debug APK
flutter build apk --debug

# Build release APK
flutter build apk --release

# Run on connected Android TV device
flutter run
```

### TV Device Installation
1. Enable Developer Options on your Android TV
2. Enable USB Debugging
3. Connect via ADB or sideload the APK
4. Install using: `adb install app-debug.apk`

## Usage

### Navigation
- **D-pad**: Navigate between refresh and exit buttons
- **Select/Enter**: Activate buttons
- **Back**: Exit application

### Information Sections
1. **Device Information**: Model, OS version, kernel
2. **Memory Information**: RAM usage and statistics
3. **Storage Information**: Disk space and usage
4. **Running Processes**: Active apps and memory usage

### Controls
- **Refresh Button**: Manually update all system information
- **Exit Button**: Close the application

## Development

### Project Structure
```
lib/
├── main.dart                 # Main application entry point
├── screens/
│   └── system_monitor.dart   # Main monitoring interface
└── models/
    ├── info_item.dart        # Data model for information display
    └── process_info.dart     # Process information model
```

### Key Features
- **Real-time Monitoring**: 5-second update intervals
- **Error Handling**: Graceful fallback for unavailable data
- **Memory Efficient**: Optimized for TV resource constraints
- **Accessibility**: High contrast and large text for TV viewing

### Customization
To modify update frequency, change the timer duration in `_startPeriodicUpdate()`:
```dart
_updateTimer = Timer.periodic(const Duration(seconds: 5), (_) {
  _loadSystemInfo();
});
```

## Permissions

### Required Permissions
- `READ_PHONE_STATE`: Device information access
- `ACCESS_NETWORK_STATE`: Network status monitoring
- `INTERNET`: Network connectivity checks
- `GET_TASKS`: Running process information
- `REAL_GET_TASKS`: Enhanced process monitoring

### TV Features
- `android.software.leanback`: TV interface support
- `android.hardware.touchscreen`: Declared as not required

## Troubleshooting

### Common Issues
1. **No Device Connected**: Ensure Android TV is connected via ADB
2. **Permission Denied**: Enable USB debugging on TV device
3. **Build Failures**: Run `flutter clean` and `flutter pub get`

### System Information Not Loading
- Check device permissions
- Verify Android TV compatibility
- Review logcat output for specific errors

## Contributing

1. Fork the repository
2. Create a feature branch
3. Add TV-specific optimizations
4. Test on actual Android TV hardware
5. Submit pull request with detailed description

## License

This project is licensed under the MIT License. See LICENSE file for details.

## Support

For issues related to:
- **TV Compatibility**: Check Android TV documentation
- **Flutter Development**: Refer to Flutter.dev
- **System Information**: Review plugin documentation

## Version History

- **v1.0.0**: Initial release with basic system monitoring
  - Device information display
  - Memory and storage monitoring  
  - Running process listing
  - TV remote navigation support
  - Real-time data updates

## Contact

### TheCableGuy Development Team

For professional support, custom development, or enterprise solutions:

#### Contact Information
- **Website**: [thecableguy.dev](https://thecableguy.dev)
- **Email**: info@thecableguy.dev
- **GitHub**: [github.com/thecableguy](https://github.com/thecableguy)

#### Services Offered
- **System Monitoring Solutions**: Custom performance monitoring applications
- **TV & Android TV Development**: Specialized Android TV application development
- **Performance Analysis**: System optimization and analysis tools
- **Custom Solutions**: Tailored software solutions for specific requirements

#### Support Areas
- Google TV / Android TV optimization
- Flutter application development
- System monitoring and analytics
- Performance tuning and analysis
- Custom UI/UX for TV interfaces

---

*TheCableGuy - Connecting technology solutions to your needs*# system-info
