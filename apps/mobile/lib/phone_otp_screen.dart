import 'package:flutter/material.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class PhoneOtpScreen extends StatefulWidget {
  const PhoneOtpScreen({super.key});
  @override
  State<PhoneOtpScreen> createState() => _PhoneOtpScreenState();
}
class _PhoneOtpScreenState extends State<PhoneOtpScreen> {
  final name = TextEditingController();
  final phoneInput = TextEditingController();
  final otp = TextEditingController();
  bool otpSent = false;
  bool busy = false;
  String message = '';
  String get fullPhone => '+91\${phoneInput.text.trim()}';

  Future<void> sendOtp() async {
    if (name.text.trim().isEmpty || !RegExp(r'^\d{10}$').hasMatch(phoneInput.text.trim())) {
      setState(() => message = 'మీ పేరు మరియు సరైన 10 అంకెల మొబైల్ నంబర్ ఇవ్వండి.');
      return;
    }
    setState(() { busy = true; message = 'OTP పంపుతున్నాము...'; });
    try {
      await Supabase.instance.client.auth.signInWithOtp(
        phone: fullPhone, data: {'full_name': name.text.trim()},
      );
      setState(() { otpSent = true; message = 'SMSలో వచ్చిన OTP నమోదు చేయండి.'; });
    } on AuthException catch (e) {
      setState(() => message = 'OTP పంపలేకపోయాము: \${e.message}');
    } catch (_) {
      setState(() => message = 'ప్రస్తుతం OTP పంపలేకపోయాము. మళ్లీ ప్రయత్నించండి.');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  Future<void> verifyOtp() async {
    if (!RegExp(r'^\d{6}$').hasMatch(otp.text.trim())) {
      setState(() => message = '6 అంకెల OTP నమోదు చేయండి.');
      return;
    }
    setState(() { busy = true; message = 'ధృవీకరిస్తున్నాము...'; });
    try {
      await Supabase.instance.client.auth.verifyOTP(
        phone: fullPhone, token: otp.text.trim(), type: OtpType.sms,
      );
    } on AuthException catch (e) {
      setState(() => message = 'OTP ధృవీకరణ కాలేదు: \${e.message}');
    } catch (_) {
      setState(() => message = 'ధృవీకరణలో సమస్య వచ్చింది. మళ్లీ ప్రయత్నించండి.');
    } finally {
      if (mounted) setState(() => busy = false);
    }
  }

  @override
  void dispose() {
    name.dispose(); phoneInput.dispose(); otp.dispose(); super.dispose();
  }

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: const Text('HOMECARE 360')),
    body: Center(child: SingleChildScrollView(
      padding: const EdgeInsets.all(22),
      child: ConstrainedBox(
        constraints: const BoxConstraints(maxWidth: 440),
        child: Card(child: Padding(
          padding: const EdgeInsets.all(22),
          child: Column(crossAxisAlignment: CrossAxisAlignment.stretch, children: [
            const Icon(Icons.home_health_outlined, size: 54, color: Color(0xFF167C83)),
            const SizedBox(height: 12),
            const Text('స్వాగతం', textAlign: TextAlign.center,
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.w800, color: Color(0xFF102D4C))),
            const Text('మొబైల్ నంబర్‌తో సురక్షితంగా లాగిన్ అవ్వండి', textAlign: TextAlign.center),
            const SizedBox(height: 22),
            TextField(controller: name, decoration: const InputDecoration(labelText: 'మీ పేరు', border: OutlineInputBorder())),
            const SizedBox(height: 12),
            TextField(controller: phoneInput, keyboardType: TextInputType.phone, maxLength: 10,
              decoration: const InputDecoration(labelText: 'మొబైల్ నంబర్', prefixText: '+91 ', border: OutlineInputBorder())),
            if (otpSent) ...[
              const SizedBox(height: 12),
              TextField(controller: otp, keyboardType: TextInputType.number, maxLength: 6,
                decoration: const InputDecoration(labelText: 'OTP నమోదు చేయండి', border: OutlineInputBorder())),
            ],
            const SizedBox(height: 14),
            FilledButton(onPressed: busy ? null : (otpSent ? verifyOtp : sendOtp),
              child: Text(busy ? 'దయచేసి వేచి ఉండండి...' : (otpSent ? 'OTP ధృవీకరించండి' : 'OTP పంపండి'))),
            if (message.isNotEmpty) Padding(padding: const EdgeInsets.only(top: 14),
              child: Text(message, textAlign: TextAlign.center)),
            const SizedBox(height: 8),
            const Text('SMS Provider సెటప్ పూర్తయిన తర్వాతే నిజమైన OTP వస్తుంది.',
              textAlign: TextAlign.center, style: TextStyle(fontSize: 12, color: Colors.blueGrey)),
          ]),
        )),
      ),
    )),
  );
}
