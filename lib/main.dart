import 'package:material_ui/material_ui.dart';
import 'services/usage_service.dart';

void main() {
  runApp(const SocialGuardApp());
}

class SocialGuardApp extends StatelessWidget {
  const SocialGuardApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'SocialGuard',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: const Color(0xFFF7F8FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: const Color(0xFF16A36A),
          brightness: Brightness.light,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Color(0xFFF7F8FA),
          surfaceTintColor: Colors.transparent,
        ),
      ),
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int selectedIndex = 0;

  final pages = const [
    DashboardScreen(),
    AppsScreen(),
    SettingsScreen(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(child: pages[selectedIndex]),
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() => selectedIndex = index);
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.grid_view_rounded),
            label: 'Dashboard',
          ),
          NavigationDestination(
            icon: Icon(Icons.apps_rounded),
            label: 'Applications',
          ),
          NavigationDestination(
            icon: Icon(Icons.settings_outlined),
            label: 'Settings',
          ),
        ],
      ),
    );
  }
}

class DashboardScreen extends StatelessWidget {
  const DashboardScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'SocialGuard',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        const Text(
          'Manage your digital habits.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 28),

        Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            children: [
              const Text(
                "TODAY'S SCREEN TIME",
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                  letterSpacing: 1,
                ),
              ),
              const SizedBox(height: 20),
              Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    width: 180,
                    height: 180,
                    child: CircularProgressIndicator(
                      value: 0.625,
                      strokeWidth: 12,
                      strokeCap: StrokeCap.round,
                      backgroundColor: const Color(0xFFE8F1EC),
                      valueColor: const AlwaysStoppedAnimation(
                        Color(0xFF16A36A),
                      ),
                    ),
                  ),
                  const Column(
                    children: [
                      Text(
                        '01:15',
                        style: TextStyle(
                          fontSize: 36,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        'of 02:00 hours',
                        style: TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                '45 minutes remaining',
                style: TextStyle(
                  color: Color(0xFF16A36A),
                  fontWeight: FontWeight.w600,
                ),
              ),
            ],
          ),
        ),

        const SizedBox(height: 24),
        const Text(
          'App Usage',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 12),

        const UsageTile(
          name: 'Instagram',
          time: '35 min',
          icon: Icons.camera_alt_outlined,
        ),
        const UsageTile(
          name: 'TikTok',
          time: '25 min',
          icon: Icons.music_note_rounded,
        ),
        const UsageTile(
          name: 'Facebook',
          time: '10 min',
          icon: Icons.facebook_rounded,
        ),
        const UsageTile(
          name: 'Threads',
          time: '5 min',
          icon: Icons.alternate_email_rounded,
        ),

        const SizedBox(height: 12),
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: const Color(0xFFE8F5ED),
            borderRadius: BorderRadius.circular(14),
          ),
          child: const Row(
            children: [
              Icon(Icons.check_circle_outline, color: Color(0xFF16A36A)),
              SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Your social media usage is within the daily limit.',
                  style: TextStyle(color: Color(0xFF167348)),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}

class UsageTile extends StatelessWidget {
  final String name;
  final String time;
  final IconData icon;

  const UsageTile({
    super.key,
    required this.name,
    required this.time,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              color: const Color(0xFFE8F5ED),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(icon, color: const Color(0xFF16A36A)),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              name,
              style: const TextStyle(fontWeight: FontWeight.w600),
            ),
          ),
          Text(
            time,
            style: const TextStyle(
              color: Colors.grey,
              fontWeight: FontWeight.w500,
            ),
          ),
        ],
      ),
    );
  }
}

class AppsScreen extends StatefulWidget {
  const AppsScreen({super.key});

  @override
  State<AppsScreen> createState() => _AppsScreenState();
}

class _AppsScreenState extends State<AppsScreen> {
  final apps = {
    'Instagram': true,
    'Facebook': true,
    'TikTok': true,
    'Threads': true,
    'X': true,
    'WhatsApp': false,
  };

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Applications',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 6),
        const Text(
          'Choose which apps count toward your daily limit.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 24),
        ...apps.entries.map((app) {
          return SwitchListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            tileColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            title: Text(app.key),
            subtitle: Text(
              app.key == 'WhatsApp'
                  ? 'Excluded from tracking'
                  : 'Included in daily limit',
            ),
            value: app.value,
            activeThumbColor: const Color(0xFF16A36A),
            onChanged: (value) {
              setState(() => apps[app.key] = value);
            },
          );
        }),
      ],
    );
  }
}

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double dailyLimit = 120;

  @override
  Widget build(BuildContext context) {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Settings',
          style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.all(20),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'Daily Social Media Limit',
                style: TextStyle(fontWeight: FontWeight.bold),
              ),
              const SizedBox(height: 16),
              Text(
                '${dailyLimit ~/ 60} hours '
                '${dailyLimit.toInt() % 60} minutes',
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Slider(
                value: dailyLimit,
                min: 30,
                max: 360,
                divisions: 22,
                activeColor: const Color(0xFF16A36A),
                label: '${dailyLimit.toInt()} minutes',
                onChanged: (value) {
                  setState(() => dailyLimit = value);
                },
              ),
              const Text(
                'Total time across all selected applications.',
                style: TextStyle(color: Colors.grey, fontSize: 12),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
