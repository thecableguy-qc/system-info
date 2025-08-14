import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:device_info_plus/device_info_plus.dart';
import 'package:system_info2/system_info2.dart';
import 'dart:async';
import 'dart:io';
import 'package:url_launcher/url_launcher.dart';

void main() {
  runApp(const TVSystemMonitorApp());
}

class TVSystemMonitorApp extends StatelessWidget {
  const TVSystemMonitorApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'TheCableGuy TV System Monitor',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        scaffoldBackgroundColor: const Color(0xFF1a1a2e),
        cardTheme: CardThemeData(
          color: const Color(0xFF16213e),
          elevation: 8,
        ),
        textTheme: const TextTheme(
          headlineLarge: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold),
          headlineMedium: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w600),
          bodyLarge: TextStyle(color: Colors.white70, fontSize: 18),
          bodyMedium: TextStyle(color: Colors.white70, fontSize: 16),
        ),
      ),
      home: const SystemMonitorScreen(),
    );
  }
}

class SystemMonitorScreen extends StatefulWidget {
  const SystemMonitorScreen({super.key});

  @override
  State<SystemMonitorScreen> createState() => _SystemMonitorScreenState();
}

class _SystemMonitorScreenState extends State<SystemMonitorScreen> {
  String deviceModel = '';
  String androidVersion = '';
  String kernelVersion = '';
  String uptime = '';
  String ipAddress = '';
  String gateway = '';
  String dnsServers = '';
  int totalMemory = 0;
  int usedMemory = 0;
  double totalStorage = 0;
  double usedStorage = 0;
  List<String> runningApps = [];
  double cpuUsage = 0.0;
  Timer? _timer;

  final FocusNode _facebookFocus = FocusNode();
  final FocusNode _emailFocus = FocusNode();
  bool _facebookHasFocus = false;
  bool _emailHasFocus = false;

  @override
  void initState() {
    super.initState();
    _loadSystemInfo();
    _startPeriodicUpdate();

    // Add focus listeners
    _facebookFocus.addListener(() {
      setState(() {
        _facebookHasFocus = _facebookFocus.hasFocus;
      });
    });

    _emailFocus.addListener(() {
      setState(() {
        _emailHasFocus = _emailFocus.hasFocus;
      });
    });

    // Request focus on the first focusable element for TV navigation
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _facebookFocus.requestFocus();
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _facebookFocus.dispose();
    _emailFocus.dispose();
    super.dispose();
  }

  void _startPeriodicUpdate() {
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      _loadSystemInfo();
    });
  }

  Future<void> _loadSystemInfo() async {
    await _loadDeviceInfo();
    await _loadMemoryInfo();
    await _loadStorageInfo();
    await _loadCpuUsage();
    await _loadNetworkInfo();
    await _loadSystemDetails();
    _loadRunningApps();
  }

  Future<void> _loadDeviceInfo() async {
    try {
      DeviceInfoPlugin deviceInfo = DeviceInfoPlugin();
      if (Platform.isAndroid) {
        AndroidDeviceInfo androidInfo = await deviceInfo.androidInfo;
        setState(() {
          deviceModel = '${androidInfo.manufacturer} ${androidInfo.model}';
          androidVersion = 'Android ${androidInfo.version.release} (API ${androidInfo.version.sdkInt})';
        });
      }
    } catch (e) {
      setState(() {
        deviceModel = 'Unknown Device';
        androidVersion = 'Unknown OS';
      });
    }
  }

  Future<void> _loadMemoryInfo() async {
    try {
      int totalMem = SysInfo.getTotalPhysicalMemory();
      int freeMem = SysInfo.getFreePhysicalMemory();
      setState(() {
        totalMemory = totalMem ~/ (1024 * 1024); // Convert to MB
        usedMemory = (totalMem - freeMem) ~/ (1024 * 1024); // Convert to MB
      });
    } catch (e) {
      setState(() {
        totalMemory = 0;
        usedMemory = 0;
      });
    }
  }

  Future<void> _loadStorageInfo() async {
    try {
      // Placeholder for storage info - would need native Android implementation
      setState(() {
        totalStorage = 32000; // Placeholder - would get from native Android
        usedStorage = 16000;  // Placeholder - would get from native Android
      });
    } catch (e) {
      setState(() {
        totalStorage = 0;
        usedStorage = 0;
      });
    }
  }

  Future<void> _loadCpuUsage() async {
    try {
      // Simple CPU usage estimation based on process activity
      // In a real implementation, this would use native Android APIs
      setState(() {
        cpuUsage = (20 + (DateTime.now().millisecondsSinceEpoch % 30)).toDouble();
      });
    } catch (e) {
      setState(() {
        cpuUsage = 0.0;
      });
    }
  }

  Future<void> _loadNetworkInfo() async {
    try {
      // Placeholder for network info - would need native Android implementation
      setState(() {
        ipAddress = '192.168.1.100'; // Placeholder
        gateway = '192.168.1.1'; // Placeholder
        dnsServers = '8.8.8.8, 8.8.4.4'; // Placeholder
      });
    } catch (e) {
      setState(() {
        ipAddress = 'N/A';
        gateway = 'N/A';
        dnsServers = 'N/A';
      });
    }
  }

  Future<void> _loadSystemDetails() async {
    try {
      // Placeholder for system details - would need native Android implementation
      setState(() {
        kernelVersion = 'Linux 5.4.0'; // Placeholder
        uptime = '2d 5h 30m'; // Placeholder
      });
    } catch (e) {
      setState(() {
        kernelVersion = 'N/A';
        uptime = 'N/A';
      });
    }
  }

  void _loadRunningApps() {
    // Placeholder for running apps - would need native Android implementation
    setState(() {
      runningApps = [
        'Android System',
        'System UI',
        'Settings',
        'Google Play Services',
        'Chrome',
        'YouTube TV',
        'Netflix',
        'Prime Video',
      ];
    });
  }

  Future<void> _launchUrl(String url) async {
    final Uri uri = Uri.parse(url);
    if (await canLaunchUrl(uri)) {
      await launchUrl(uri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          // System Information Section (Top) - Ultra compact
          Expanded(
            flex: 9,
            child: Padding(
              padding: const EdgeInsets.all(4.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Center(
                    child: Text(
                      'TheCableGuy TV System Monitor',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                      textAlign: TextAlign.center,
                    ),
                  ),
                  const SizedBox(height: 3),
                  Expanded(
                    child: GridView.count(
                      crossAxisCount: 2,
                      crossAxisSpacing: 3,
                      mainAxisSpacing: 3,
                      childAspectRatio: 2.3,
                      children: [
                        _buildCompactInfoCard(
                          'Device Info',
                          [
                            InfoItem('Model', deviceModel.isNotEmpty ? deviceModel : 'Loading...'),
                            InfoItem('OS', androidVersion.isNotEmpty ? androidVersion.split(' ').take(2).join(' ') : 'Loading...'),
                            InfoItem('Kernel', kernelVersion),
                            InfoItem('Uptime', uptime),
                          ],
                          Icons.tv,
                        ),
                        _buildCompactInfoCard(
                          'Memory & CPU',
                          [
                            InfoItem('Total RAM', '${totalMemory}MB'),
                            InfoItem('Used RAM', '${usedMemory}MB (${totalMemory > 0 ? ((usedMemory / totalMemory) * 100).toInt() : 0}%)'),
                            InfoItem('CPU Usage', '${cpuUsage.toInt()}%'),
                          ],
                          Icons.memory,
                        ),
                        _buildCompactInfoCard(
                          'Network',
                          [
                            InfoItem('IP Address', ipAddress),
                            InfoItem('Gateway', gateway),
                            InfoItem('DNS', dnsServers),
                          ],
                          Icons.network_wifi,
                        ),
                        _buildCompactInfoCard(
                          'Storage',
                          [
                            InfoItem('Total', '${(totalStorage / 1000).toStringAsFixed(1)}GB'),
                            InfoItem('Used', '${(usedStorage / 1000).toStringAsFixed(1)}GB'),
                            InfoItem('Free', '${((totalStorage - usedStorage) / 1000).toStringAsFixed(1)}GB'),
                          ],
                          Icons.storage,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          // Contact Section (Bottom) - Compact layout
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
            decoration: BoxDecoration(
              color: const Color(0xFF1a1a2e),
              border: Border.all(
                color: Colors.white.withValues(alpha: 0.1),
                width: 1,
              ),
            ),
            child: Column(
              children: [
                // App Version
                Text(
                  'TheCableGuy TV System Monitor',
                  style: const TextStyle(
                    fontSize: 14,
                    color: Colors.white70,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  'Version 1.0.0',
                  style: const TextStyle(
                    fontSize: 12,
                    color: Colors.white60,
                    fontWeight: FontWeight.w400,
                  ),
                ),
                const SizedBox(height: 3),

                // Contact Information - Compact layout
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    // Left Logo
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: Image.asset(
                        'assets/images/TheCableGuy-system.png',
                        width: 16,
                        height: 16,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.monitor,
                            color: Colors.white70,
                            size: 12,
                          );
                        },
                      ),
                    ),

                    const SizedBox(width: 3),

                    // Facebook Link
                    Focus(
                      focusNode: _facebookFocus,
                      child: GestureDetector(
                        onTap: () => _launchUrl('https://www.facebook.com/share/169oPW4Sxq/'),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF1877F2), // Facebook blue
                            borderRadius: BorderRadius.circular(4),
                            border: _facebookHasFocus
                                ? Border.all(color: Colors.yellow, width: 2)
                                : null,
                            boxShadow: _facebookHasFocus
                                ? [
                                    BoxShadow(
                                      color: Colors.yellow.withValues(alpha: 0.6),
                                      blurRadius: 6,
                                      spreadRadius: 1,
                                    ),
                                  ]
                                : null,
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.facebook,
                                color: Colors.white,
                                size: 14,
                              ),
                              SizedBox(width: 3),
                              Text(
                                'Facebook',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 6),

                    // Email Link
                    Focus(
                      focusNode: _emailFocus,
                      child: GestureDetector(
                        onTap: () => _launchUrl('mailto:alex.parent.qc@gmail.com'),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 6,
                            vertical: 3,
                          ),
                          decoration: BoxDecoration(
                            color: const Color(0xFF34495E), // Dark gray for email
                            borderRadius: BorderRadius.circular(4),
                            border: _emailHasFocus
                                ? Border.all(color: Colors.yellow, width: 2)
                                : null,
                            boxShadow: _emailHasFocus
                                ? [
                                    BoxShadow(
                                      color: Colors.yellow.withValues(alpha: 0.6),
                                      blurRadius: 6,
                                      spreadRadius: 1,
                                    ),
                                  ]
                                : null,
                          ),
                          child: const Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.email,
                                color: Colors.white,
                                size: 14,
                              ),
                              SizedBox(width: 3),
                              Text(
                                'Contact',
                                style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 14,
                                  fontWeight: FontWeight.w600,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(width: 3),

                    // Right Logo
                    SizedBox(
                      width: 16,
                      height: 16,
                      child: Image.asset(
                        'assets/images/TheCableGuy-system.png',
                        width: 16,
                        height: 16,
                        fit: BoxFit.contain,
                        errorBuilder: (context, error, stackTrace) {
                          return const Icon(
                            Icons.monitor,
                            color: Colors.white70,
                            size: 12,
                          );
                        },
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCompactInfoCard(String title, List<InfoItem> items, IconData icon) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(3.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                Icon(icon, color: Colors.blue, size: 20),
                const SizedBox(width: 2),
                Text(
                  title,
                  style: const TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold),
                ),
              ],
            ),
            const SizedBox(height: 1),
            Expanded(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: items.map((item) => Padding(
                  padding: const EdgeInsets.symmetric(vertical: 0.5),
                  child: Row(
                    children: [
                      Expanded(
                        flex: 2,
                        child: Text(
                          item.label,
                          style: const TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                      ),
                      Expanded(
                        flex: 3,
                        child: Text(
                          item.value,
                          style: const TextStyle(color: Colors.white, fontSize: 14),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                )).toList(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class InfoItem {
  final String label;
  final String value;

  InfoItem(this.label, this.value);
}
