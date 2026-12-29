import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'phone_otp_screen.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  const url = String.fromEnvironment('SUPABASE_URL');
  const key = String.fromEnvironment('SUPABASE_PUBLISHABLE_KEY');
  if (url.isNotEmpty && key.isNotEmpty) {
    await Supabase.initialize(url: url, publishableKey: key);
  }
  runApp(HomeCare360App(backendReady: url.isNotEmpty && key.isNotEmpty));
}

class HomeCare360App extends StatelessWidget {
  const HomeCare360App({super.key, required this.backendReady});
  final bool backendReady;

  static const navy = Color(0xFF102D4C);
  static const teal = Color(0xFF167C83);
  static const gold = Color(0xFFC6A96B);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'HOMECARE 360',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: const Color(0xFFF5F8FA),
        colorScheme: ColorScheme.fromSeed(
          seedColor: teal,
          primary: navy,
          secondary: teal,
          surface: Colors.white,
        ),
        appBarTheme: const AppBarTheme(
          backgroundColor: Colors.white,
          foregroundColor: navy,
          centerTitle: false,
          elevation: 0,
        ),
        cardTheme: CardThemeData(
          color: Colors.white,
          elevation: 0,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(18),
            side: const BorderSide(color: Color(0xFFE4EBEF)),
          ),
        ),
      ),
      home: !backendReady
          ? const Scaffold(body: Center(child: Text('Backend setup required. Configure Supabase dart-defines.')))
          : StreamBuilder<AuthState>(
              stream: Supabase.instance.client.auth.onAuthStateChange,
              builder: (context, snapshot) => Supabase.instance.client.auth.currentSession == null
                  ? const PhoneOtpScreen()
                  : const PatientHomeScreen(),
            ),
    );
  }
}

class PatientHomeScreen extends StatelessWidget {
  const PatientHomeScreen({super.key});

  static const services = <_ServiceItem>[
    _ServiceItem('డాక్టర్', 'Doctor consultation', Icons.medical_services_outlined),
    _ServiceItem('నర్సింగ్', 'Nursing care', Icons.health_and_safety_outlined),
    _ServiceItem('ల్యాబ్ టెస్టులు', 'Lab tests', Icons.biotech_outlined),
    _ServiceItem('ఫిజియోథెరపీ', 'Physiotherapy', Icons.accessibility_new),
    _ServiceItem('మ్యూజిక్ థెరపీ', 'Music therapy', Icons.music_note_outlined),
    _ServiceItem('ఎల్డర్ కేర్', 'Elder care', Icons.elderly_outlined),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('HOMECARE 360', style: TextStyle(fontWeight: FontWeight.w800)),
            Text(
              'Complete Healthcare at Your Doorstep.',
              style: TextStyle(fontSize: 11, color: Color(0xFF167C83)),
            ),
          ],
        ),
        actions: [
          IconButton(
            tooltip: 'Help',
            onPressed: () => _showInfo(context),
            icon: const Icon(Icons.help_outline),
          ),
        ],
      ),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(18, 18, 18, 28),
          children: [
            Container(
              padding: const EdgeInsets.all(22),
              decoration: BoxDecoration(
                color: HomeCare360App.navy,
                borderRadius: BorderRadius.circular(22),
              ),
              child: const Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(Icons.home_outlined, color: HomeCare360App.gold, size: 38),
                  SizedBox(height: 14),
                  Text(
                    'మీ ఆరోగ్యం మా ప్రాధాన్యత',
                    style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w700),
                  ),
                  SizedBox(height: 6),
                  Text(
                    'మీకు కావాల్సిన ఆరోగ్య సేవను ఎంచుకోండి.',
                    style: TextStyle(color: Color(0xFFD5E2EA), fontSize: 14),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 26),
            const Text(
              'సేవలు ఎంచుకోండి',
              style: TextStyle(fontSize: 20, fontWeight: FontWeight.w800, color: HomeCare360App.navy),
            ),
            const SizedBox(height: 12),
            GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: services.length,
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                crossAxisSpacing: 12,
                mainAxisSpacing: 12,
                childAspectRatio: 1.22,
              ),
              itemBuilder: (context, index) {
                final service = services[index];
                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(18),
                    onTap: () => _showInfo(context),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Icon(service.icon, color: HomeCare360App.teal, size: 30),
                          const SizedBox(height: 10),
                          Text(service.title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                          Text(service.subtitle, style: const TextStyle(fontSize: 11, color: Colors.blueGrey)),
                        ],
                      ),
                    ),
                  ),
                );
              },
            ),
            const SizedBox(height: 18),
            const Text(
              'ప్రస్తుతం ఇది యాప్ ప్రారంభ రూపకల్పన మాత్రమే. లాగిన్ మరియు బుకింగ్ ఇంకా అనుసంధానం కాలేదు.',
              style: TextStyle(fontSize: 12, color: Colors.blueGrey),
            ),
          ],
        ),
      ),
    );
  }

  static void _showInfo(BuildContext context) {
    showDialog<void>(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('త్వరలో అందుబాటులోకి వస్తుంది'),
        content: const Text('ఈ ఫీచర్‌ను సురక్షితమైన బ్యాక్‌ఎండ్‌తో అనుసంధానించిన తర్వాత ప్రారంభిస్తాము.'),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('సరే')),
        ],
      ),
    );
  }
}

class _ServiceItem {
  const _ServiceItem(this.title, this.subtitle, this.icon);
  final String title;
  final String subtitle;
  final IconData icon;
}
