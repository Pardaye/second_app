import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Bank UI',
      theme: ThemeData(
        useMaterial3: true,
        fontFamily: 'Roboto',
        colorScheme: ColorScheme.fromSeed(seedColor: const Color(0xFFE65100)),
      ),
      home: const LoginPage(),
    );
  }
}

// --- 1. LOGIN ---
class LoginPage extends StatelessWidget {
  const LoginPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 24.0),
          child: Column(children: [
            const SizedBox(height: 40),
            Container(width: 70, height: 70, decoration: BoxDecoration(color: const Color(0xFFE65100), borderRadius: BorderRadius.circular(15)), child: const Icon(Icons.account_balance, color: Colors.white, size: 40)),
            const SizedBox(height: 20),
            const Text('Xush kelibsiz', style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold)),
            const Text('Davom etish uchun tizimga kiring', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 30),
            _f("Telefon raqami", "+998 90 123 45 67", i: Icons.phone_outlined),
            const SizedBox(height: 15),
            _f("Parol", "........", p: true, i: Icons.visibility_off_outlined),
            Align(alignment: Alignment.centerRight, child: TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ForgotPasswordPage())), child: const Text('Parolni unutdingizmi?', style: TextStyle(color: Color(0xFFE65100), fontSize: 12)))),
            const SizedBox(height: 10),
            ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const SecurityPage())),
              style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))),
              child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Kirish'), SizedBox(width: 8), Icon(Icons.login_outlined, size: 18)]),
            ),
            const SizedBox(height: 30),
            Row(mainAxisAlignment: MainAxisAlignment.center, children: [
              const Text('Hisobingiz yo\'qmi? '),
              GestureDetector(
                onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const RegisterPage())),
                child: const Text('Ro\'yxatdan o\'tish', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold)),
              ),
            ]),
          ]),
        ),
      ),
    );
  }
  Widget _f(String l, String h, {bool p = false, IconData? i}) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)), const SizedBox(height: 6), TextField(obscureText: p, decoration: InputDecoration(hintText: h, suffixIcon: Icon(i, color: Colors.grey, size: 20), contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide(color: Colors.grey.shade300))))]);
}

// --- 2. PIN KOD TASDIQLASH ---
class SecurityPage extends StatefulWidget {
  const SecurityPage({super.key});
  @override
  State<SecurityPage> createState() => _SecurityPageState();
}
class _SecurityPageState extends State<SecurityPage> {
  String _pin = "";
  void _onKey(dynamic k) {
    setState(() {
      if (k is String && _pin.length < 4) { _pin += k; if (_pin.length == 4) Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const MainScreen()), (r) => false); }
      else if (k is IconData && _pin.isNotEmpty) { _pin = _pin.substring(0, _pin.length - 1); }
    });
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Tasdiqlash', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), centerTitle: true),
      body: Column(children: [
        const SizedBox(height: 30),
        const CircleAvatar(radius: 40, backgroundColor: Color(0xFFF2F4F7), child: Icon(Icons.fingerprint, size: 45, color: Color(0xFF2970FF))),
        const SizedBox(height: 40),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: List.generate(4, (i) => Container(margin: const EdgeInsets.symmetric(horizontal: 8), width: 50, height: 60, decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: i == _pin.length ? const Color(0xFF2970FF) : Colors.grey.shade200, width: 2)), child: Center(child: Text(i < _pin.length ? "●" : "", style: const TextStyle(fontSize: 20, color: Color(0xFF2970FF))))))),
        const Spacer(),
        Container(padding: const EdgeInsets.symmetric(vertical: 20), color: const Color(0xFFF9FAFB), child: Column(children: [_row(['1','2','3']), _row(['4','5','6']), _row(['7','8','9']), _row([null,'0',Icons.backspace_outlined])]))
      ]),
    );
  }
  Widget _row(List<dynamic> ks) => Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: ks.map((k) => k == null ? const SizedBox(width: 80) : TextButton(onPressed: () => _onKey(k), style: TextButton.styleFrom(minimumSize: const Size(80, 80)), child: k is IconData ? Icon(k, color: Colors.black, size: 28) : Text(k.toString(), style: const TextStyle(fontSize: 26, color: Colors.black, fontWeight: FontWeight.w500)))).toList());
}

// --- 3. DASHBOARD ---
class DashboardPage extends StatelessWidget {
  const DashboardPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: SingleChildScrollView(
        child: Column(children: [
          Container(
            margin: const EdgeInsets.fromLTRB(16, 40, 16, 0),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(color: const Color(0xFF27AE60), borderRadius: BorderRadius.circular(12)),
            child: const Row(children: [Icon(Icons.check_circle_outline, color: Colors.white, size: 20), SizedBox(width: 12), Expanded(child: Text('Karta muvaffaqiyatli qo\'shildi!', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 13))), Icon(Icons.close, color: Colors.white, size: 16)]),
          ),
          Container(
            margin: const EdgeInsets.all(16),
            padding: const EdgeInsets.all(24),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: const LinearGradient(colors: [Color(0xFFE65100), Color(0xFFD84315)])),
            child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
              const Text('Umumiy balans', style: TextStyle(color: Colors.white70, fontSize: 13)),
              const SizedBox(height: 8),
              const Row(crossAxisAlignment: CrossAxisAlignment.end, children: [Text('16,700,000', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.bold)), SizedBox(width: 8), Padding(padding: EdgeInsets.only(bottom: 6), child: Text('UZS', style: TextStyle(color: Colors.white70, fontSize: 16, fontWeight: FontWeight.bold)))]),
              const SizedBox(height: 24),
              Row(children: [_btn(Icons.add_circle_outline, 'To\'ldirish'), const SizedBox(width: 12), _btn(Icons.trending_up, 'Monitoring')]),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
              _srv(Icons.account_balance_wallet_outlined, 'O\'tkazmalar'),
              _srv(Icons.receipt_long_outlined, 'To\'lovlar', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const PaymentsPage()))),
              _srv(Icons.qr_code_scanner, 'Skaner'),
              _srv(Icons.more_horiz, 'Yana'),
            ]),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('Bank kartalari', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), TextButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const AddCardPage())), child: const Text('Barchasi >', style: TextStyle(color: Colors.orange)))]),
          ),
          SingleChildScrollView(scrollDirection: Axis.horizontal, padding: const EdgeInsets.symmetric(horizontal: 16), child: Row(children: [_card('HUMO', 'Debet Karta', '4,250,000', '4412', const Color(0xFF1D2939), isNew: true), const SizedBox(width: 12), _card('UZCARD', 'Asosiy karta', '8,200,000', '8842', const Color(0xFF3F51B5))])),
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 24, 16, 12),
            child: Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Text('So\'nggi amallar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), const Text('Hammasi', style: TextStyle(color: Colors.grey))]),
          ),
          _tx(context, 'Beeline Mobile', 'Bugun, 10:45', '-25,000 UZS', Icons.wifi_tethering, Colors.blue),
          _tx(context, 'O\'tkazma (Jasur A.)', 'Kecha, 22:10', '+1,200,000 UZS', Icons.arrow_upward, Colors.green, isInc: true),
          _tx(context, 'Korzinka.uz', 'Kecha, 18:30', '-184,000 UZS', Icons.shopping_bag_outlined, Colors.orange),
          const SizedBox(height: 20),
        ]),
      ),
    );
  }
  Widget _btn(IconData i, String t) => Expanded(child: Container(padding: const EdgeInsets.symmetric(vertical: 10), decoration: BoxDecoration(color: Colors.white.withOpacity(0.15), borderRadius: BorderRadius.circular(10)), child: Row(mainAxisAlignment: MainAxisAlignment.center, children: [Icon(i, color: Colors.white, size: 18), const SizedBox(width: 8), Text(t, style: const TextStyle(color: Colors.white, fontSize: 13))])));
  Widget _srv(IconData i, String t, {VoidCallback? onTap}) => GestureDetector(onTap: onTap, child: Column(children: [Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(12), border: Border.all(color: Colors.grey.shade100)), child: Icon(i, color: const Color(0xFFE65100))), const SizedBox(height: 8), Text(t, style: const TextStyle(fontSize: 11, color: Colors.grey))]));
  Widget _card(String type, String name, String sum, String last, Color bg, {bool isNew = false}) => Container(width: 280, height: 160, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: bg, borderRadius: BorderRadius.circular(20), border: isNew ? Border.all(color: Colors.orange, width: 2) : null), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(type, style: const TextStyle(color: Colors.white70, fontSize: 12, fontWeight: FontWeight.bold)), if (isNew) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: Colors.orange, borderRadius: BorderRadius.circular(4)), child: const Text('YANGI', style: TextStyle(color: Colors.white, fontSize: 8, fontWeight: FontWeight.bold)))]), const SizedBox(height: 4), Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500)), const Spacer(), Text('**** $last', style: const TextStyle(color: Colors.white, fontSize: 20, letterSpacing: 2)), const SizedBox(height: 8), Text('$sum UZS', style: const TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold))]));
  Widget _tx(BuildContext context, String t, String s, String a, IconData i, Color c, {bool isInc = false}) => Container(margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 6), padding: const EdgeInsets.all(4), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: ListTile(onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => SuccessPage(amount: a.replaceAll(RegExp(r'[^0-9]'), "")))), leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(i, color: c)), title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 14)), subtitle: Text(s, style: const TextStyle(fontSize: 12)), trailing: Text(a, style: TextStyle(fontWeight: FontWeight.bold, color: isInc ? Colors.green : Colors.red))));
}

// --- 4. PAROLNI TIKLASH ---
class ForgotPasswordPage extends StatelessWidget {
  const ForgotPasswordPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)), title: const Text('Login sahifasiga qaytish', style: TextStyle(fontSize: 14)), titleSpacing: 0),
      body: Padding(padding: const EdgeInsets.all(24.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: const Color(0xFFFFF7F2), borderRadius: BorderRadius.circular(12)), child: const Icon(Icons.restart_alt, color: Color(0xFFE65100), size: 28)),
        const SizedBox(height: 24),
        const Text('Parolni tiklash', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1D2939))),
        const SizedBox(height: 12),
        const Text('Tasdiqlash kodini olish uchun telefon raqamingizni kiriting. Biz sizga 6 xonali kodni SMS orqali yuboramiz.', style: TextStyle(color: Color(0xFF667085), fontSize: 14, height: 1.5)),
        const SizedBox(height: 32),
        const Text('Telefon raqami', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF344054))),
        const SizedBox(height: 8),
        TextField(decoration: InputDecoration(prefixText: '+998 ', hintText: '---------', border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD0D5DD))), enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD0D5DD)))), keyboardType: TextInputType.phone),
        const SizedBox(height: 32),
        ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)), elevation: 0), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Kodni yuborish'), SizedBox(width: 8), Icon(Icons.send_outlined, size: 20)])),
        const Spacer(),
        const Center(child: Text('Muammolar yuzaga kelsa qo\'llab-quvvatlash\nmarkaziga murojaat qiling', textAlign: TextAlign.center, style: TextStyle(color: Color(0xFF667085), fontSize: 12, height: 1.5))),
        const SizedBox(height: 8),
        const Center(child: Text('Yordam xizmati: 1212', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold, fontSize: 14))),
      ])),
    );
  }
}

// --- 5. RO'YXATDAN O'TISH ---
class RegisterPage extends StatelessWidget {
  const RegisterPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, leading: IconButton(icon: const Icon(Icons.arrow_back), onPressed: () => Navigator.pop(context)), title: const Text('Ro\'yxatdan o\'tish', style: TextStyle(fontSize: 14)), titleSpacing: 0),
      body: SingleChildScrollView(padding: const EdgeInsets.all(24.0), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        const Text('Hisob yaratish', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: Color(0xFF1D2939))),
        const SizedBox(height: 8),
        const Text('Davom etish uchun ma\'lumotlaringizni kiriting va bank xizmatlaridan foydalaning.', style: TextStyle(color: Color(0xFF667085), fontSize: 14, height: 1.5)),
        const SizedBox(height: 32),
        _regField('To\'liq ism', 'Ism va familiyangizni kiriting', Icons.person_outline),
        const SizedBox(height: 20),
        _regField('Telefon raqami', '(_ _ ) _ _ _ - _ _ - _ _', Icons.phone_outlined, prefix: '+998 '),
        const SizedBox(height: 20),
        _regField('Parol yaratish', 'Kamida 8 ta belgi', Icons.lock_outline, isPass: true, suffix: Icons.visibility_off_outlined),
        const SizedBox(height: 20),
        Row(children: [Checkbox(value: false, onChanged: (v) {}, shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(4))), const Expanded(child: Text.rich(TextSpan(text: 'Men ', style: TextStyle(fontSize: 12), children: [TextSpan(text: 'Foydalanish shartlari', style: TextStyle(color: Color(0xFFE65100))), TextSpan(text: ' va maxfiylik siyosatiga roziman.')])))]),
        const SizedBox(height: 32),
        ElevatedButton(onPressed: () {}, style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('Ro\'yxatdan o\'tish', style: TextStyle(fontWeight: FontWeight.bold))),
        const SizedBox(height: 40),
        Row(mainAxisAlignment: MainAxisAlignment.center, children: [const Text('Profilingiz bormi? '), GestureDetector(onTap: () => Navigator.pop(context), child: const Text('Tizimga kirish', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold)))]),
      ])),
    );
  }
  Widget _regField(String l, String h, IconData i, {String? prefix, bool isPass = false, IconData? suffix}) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text(l, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500, color: Color(0xFF344054))), const SizedBox(height: 8), TextField(obscureText: isPass, decoration: InputDecoration(prefixIcon: Icon(i, size: 20), prefixText: prefix, hintText: h, suffixIcon: Icon(suffix, size: 20), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: const BorderSide(color: Color(0xFFD0D5DD)))))]);
}

// --- 6. YANGI KARTA QO'SHISH ---
class AddCardPage extends StatelessWidget {
  const AddCardPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(title: const Text('Yangi karta qo\'shish', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)), centerTitle: true),
      body: SingleChildScrollView(padding: const EdgeInsets.all(24), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Container(height: 200, width: double.infinity, padding: const EdgeInsets.all(24), decoration: BoxDecoration(gradient: const LinearGradient(colors: [Color(0xFFF37335), Color(0xFFFD8112)]), borderRadius: BorderRadius.circular(24)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [const Icon(Icons.grid_view, color: Colors.white30, size: 40), Container(padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6), decoration: BoxDecoration(color: Colors.white.withOpacity(0.2), borderRadius: BorderRadius.circular(8)), child: const Text('HUMO', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 10)))]), const Spacer(), const Text('KARTA RAQAMI', style: TextStyle(color: Colors.white54, fontSize: 10)), const Text('**** **** **** ****', style: TextStyle(color: Colors.white, fontSize: 22, letterSpacing: 4)), const SizedBox(height: 16), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Column(crossAxisAlignment: CrossAxisAlignment.start, children: [const Text('KARTA EGASI', style: TextStyle(color: Colors.white54, fontSize: 10)), const Text('SARVAR PARDAYEV', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))]), Column(crossAxisAlignment: CrossAxisAlignment.end, children: [const Text('AMAL QILISH MUDDATI', style: TextStyle(color: Colors.white54, fontSize: 10)), const Text('00/00', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold))])])])),
        const SizedBox(height: 32), const Text('KARTA TURI', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 12, color: Colors.grey)), const SizedBox(height: 12), Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [_t('VISA', true), _t('MC', false), _t('Uzcard', false), _t('Humo', false)]),
        const SizedBox(height: 24), _i('Karta raqami', '0000 0000 0000 0000', s: Icons.camera_alt_outlined), const SizedBox(height: 20), Row(children: [Expanded(child: _i('Amal qilish muddati', 'MM/YY')), const SizedBox(width: 16), Expanded(child: _i('CVV', '***', s: Icons.help_outline))]), const SizedBox(height: 20), _i('Karta egasining ismi', 'SARVAR PARDAYEV', sub: 'IXTIYORIY'),
        const SizedBox(height: 32), Container(padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.green.withOpacity(0.05), borderRadius: BorderRadius.circular(12)), child: const Row(children: [Icon(Icons.verified_user_outlined, color: Colors.green, size: 20), SizedBox(width: 12), Expanded(child: Text('Sizning ma\'lumotlaringiz xavfsiz kanallar orqali shifrlangan holda uzatiladi.', style: TextStyle(fontSize: 10, color: Colors.grey)))])) ,
        const SizedBox(height: 32), ElevatedButton(onPressed: () => Navigator.pop(context), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14))), child: const Row(mainAxisAlignment: MainAxisAlignment.center, children: [Text('Saqlash'), SizedBox(width: 8), Icon(Icons.check_circle_outline, size: 18)])),
      ])),
    );
  }
  Widget _t(String t, bool s) => Container(width: 70, height: 45, alignment: Alignment.center, decoration: BoxDecoration(color: s ? Colors.white : const Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(8), border: Border.all(color: s ? Colors.orange : Colors.grey.shade200)), child: Text(t, style: TextStyle(fontSize: 12, fontWeight: s ? FontWeight.bold : FontWeight.normal, color: s ? Colors.orange : Colors.grey)));
  Widget _i(String l, String h, {IconData? s, String? sub}) => Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w500)), if (sub != null) Text(sub, style: const TextStyle(fontSize: 10, color: Colors.grey))]), const SizedBox(height: 8), TextField(decoration: InputDecoration(hintText: h, suffixIcon: Icon(s, color: Colors.grey, size: 20), filled: true, fillColor: const Color(0xFFF9FAFB), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)))]);
}

// --- 7. TO'LOVLAR (PAYMENTS) ---
class PaymentsPage extends StatelessWidget {
  const PaymentsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(title: const Text('To\'lovlar'), centerTitle: true),
      body: ListView(padding: const EdgeInsets.all(16), children: [
        _p(context, Icons.podcasts, 'Mobil aloqa', 'MTS, Beeline, Ucell, Uzmobile', Colors.blue, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const PaymentAmountPage()))),
        _p(context, Icons.home_outlined, 'Kommunal to\'lovlar', 'Elektr, Gaz, Suv, Issiqlik', Colors.orange, onTap: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const CommunalPaymentsPage()))),
        _p(context, Icons.wifi, 'Internet xizmatlari', 'Sarkor, Uzonline, TPS', Colors.purple),
        _p(context, Icons.tv, 'Televideniye', 'UzDigital TV, IPTV', Colors.red),
      ]),
    );
  }
  Widget _p(BuildContext context, IconData i, String t, String d, Color c, {VoidCallback? onTap}) => Container(margin: const EdgeInsets.only(bottom: 12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: ListTile(onTap: onTap, leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(i, color: c)), title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(d, style: const TextStyle(fontSize: 12)), trailing: const Icon(Icons.chevron_right, size: 18)));
}

// --- 8. KOMMUNAL TO'LOVLAR ---
class CommunalPaymentsPage extends StatelessWidget {
  const CommunalPaymentsPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      appBar: AppBar(leading: const BackButton(), title: const Text('Kommunal to\'lovlar', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold))),
      body: Column(children: [
        Padding(padding: const EdgeInsets.all(16), child: TextField(decoration: InputDecoration(hintText: 'Xizmat yetkazib beruvchini qidirish', hintStyle: const TextStyle(fontSize: 13, color: Colors.grey), prefixIcon: const Icon(Icons.search, color: Colors.grey), filled: true, fillColor: const Color(0xFFEAECF0), border: OutlineInputBorder(borderRadius: BorderRadius.circular(12), borderSide: BorderSide.none)))),
        Expanded(child: SingleChildScrollView(padding: const EdgeInsets.symmetric(horizontal: 16), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
          const Text('TEZKOR TO\'LOVLAR', style: TextStyle(color: Color(0xFF667085), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 16),
          Row(mainAxisAlignment: MainAxisAlignment.spaceEvenly, children: [
            _quick(Icons.bolt, 'Elektr'),
            _quick(Icons.opacity, 'Suv'),
            _quick(Icons.cyclone, 'Gaz'),
          ]),
          const SizedBox(height: 32),
          const Text('XIZMAT TURLARI', style: TextStyle(color: Color(0xFF667085), fontSize: 11, fontWeight: FontWeight.bold, letterSpacing: 1)),
          const SizedBox(height: 16),
          GridView.count(shrinkWrap: true, physics: const NeverScrollableScrollPhysics(), crossAxisCount: 2, crossAxisSpacing: 12, mainAxisSpacing: 12, childAspectRatio: 1.4, children: [
            _srvCard(Icons.bolt, 'Elektr energiyasi'),
            _srvCard(Icons.local_fire_department, 'Tabiiy gaz'),
            _srvCard(Icons.opacity, 'Ichimlik suvi'),
            _srvCard(Icons.thermostat, 'Issiq suv va Isitish'),
            _srvCard(Icons.delete_outline, 'Chiqindilarni olib chiqish'),
            _srvCard(Icons.settings_input_antenna, 'Uy telefoni va Internet'),
          ]),
          const SizedBox(height: 24),
        ]))),
      ]),
    );
  }
  Widget _quick(IconData i, String t) => Column(children: [Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: const Color(0xFFFFF7F2), shape: BoxShape.circle, border: Border.all(color: Colors.orange.shade100)), child: Icon(i, color: const Color(0xFFE65100), size: 24)), const SizedBox(height: 8), Text(t, style: const TextStyle(fontSize: 11, color: Colors.black54))]);
  Widget _srvCard(IconData i, String t) => Container(padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16), border: Border.all(color: Colors.grey.shade100)), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Container(padding: const EdgeInsets.all(8), decoration: BoxDecoration(color: const Color(0xFFFFF7F2), borderRadius: BorderRadius.circular(8)), child: Icon(i, color: const Color(0xFFE65100), size: 20)), const Spacer(), Text(t, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 13, color: Color(0xFF1D2939)))]));
}

// --- 9. JARAYON XARITASI ---
class ProcessMapPage extends StatelessWidget {
  const ProcessMapPage({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(elevation: 0, leading: const BackButton(), title: const Text('Jarayon xaritasi', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold))),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(children: [
          Container(width: double.infinity, padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFFFFF7F2), borderRadius: BorderRadius.circular(12), border: Border.all(color: const Color(0xFFFFE6D5))), child: const Column(crossAxisAlignment: CrossAxisAlignment.start, children: [Text('Muvaffaqiyatli yakunlash', style: TextStyle(color: Color(0xFFE65100), fontWeight: FontWeight.bold, fontSize: 16)), SizedBox(height: 8), Text('Amaliyot muvaffaqiyatli bajarildi. Endi tizim ma\'lumotlarni sinxronlashga va asosiy dashboardga qaytishga tayyor.', style: TextStyle(color: Color(0xFF667085), fontSize: 13, height: 1.4))])),
          const SizedBox(height: 32),
          _timelineStep(Icons.check, 'Yakuniy holat', 'Ekran 9 va Ekran 5 muvaffaqiyatli yakunlandi.', isDone: true, badge: 'BAJARILDI'),
          _timelineStep(Icons.ads_click, 'Amalni tasdiqlash', '\'Asosiy ekranga qaytish\' tugmasi bosilganda jarayon yangilanadi.', isCurrent: true),
          _timelineStep(Icons.sync, 'Sinxronizatsiya', 'Ma\'lumotlar server bilan bog\'lanib, kesh tozalanadi va yangi ma\'lumotlar yuklanadi.', hasProgress: true, progress: 0.67),
          _timelineStep(Icons.grid_view_rounded, 'Asosiy Dashboard', 'Siz Ekran 4 ga yo\'naltirildingiz. Barcha ma\'lumotlar yangilandi.', isDark: true, isLast: true),
          const SizedBox(height: 32),
          ElevatedButton(onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const MainScreen()), (r) => false), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), foregroundColor: Colors.white, minimumSize: const Size(double.infinity, 56), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('Asosiy ekranga qaytish >')),
          const SizedBox(height: 40),
        ]),
      ),
    );
  }
  Widget _timelineStep(IconData i, String t, String d, {bool isDone = false, bool isCurrent = false, bool isDark = false, bool isLast = false, String? badge, bool hasProgress = false, double progress = 0.0}) {
    return IntrinsicHeight(child: Row(crossAxisAlignment: CrossAxisAlignment.start, children: [
      Column(children: [
        CircleAvatar(radius: 16, backgroundColor: isDark ? const Color(0xFF1D2939) : (isDone || isCurrent ? const Color(0xFFE65100) : const Color(0xFFEAECF0)), child: Icon(i, color: Colors.white, size: 16)),
        if (!isLast) Expanded(child: Container(width: 2, color: const Color(0xFFFFE6D5))),
      ]),
      const SizedBox(width: 16),
      Expanded(child: Container(margin: const EdgeInsets.only(bottom: 24), padding: const EdgeInsets.all(16), decoration: BoxDecoration(color: isDark ? const Color(0xFF1D2939) : Colors.white, borderRadius: BorderRadius.circular(12), border: isCurrent ? Border.all(color: const Color(0xFFE65100), width: 1.5) : Border.all(color: const Color(0xFFEAECF0)), boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.03), blurRadius: 10, offset: const Offset(0, 4))]), child: Column(crossAxisAlignment: CrossAxisAlignment.start, children: [
        Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(t, style: TextStyle(fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1D2939), fontSize: 14)), if (badge != null) Container(padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4), decoration: BoxDecoration(color: const Color(0xFFD1FADF), borderRadius: BorderRadius.circular(4)), child: Text(badge, style: const TextStyle(color: Color(0xFF039855), fontSize: 9, fontWeight: FontWeight.bold)))]),
        const SizedBox(height: 6), Text(d, style: TextStyle(color: isDark ? Colors.white70 : const Color(0xFF667085), fontSize: 12, height: 1.4)),
        if (hasProgress) ...[const SizedBox(height: 12), Row(children: [Expanded(child: LinearProgressIndicator(value: progress, backgroundColor: const Color(0xFFF2F4F7), color: const Color(0xFFE65100), minHeight: 6, borderRadius: BorderRadius.circular(10))), const SizedBox(width: 10), Text('${(progress * 100).toInt()}%', style: const TextStyle(fontSize: 10, fontWeight: FontWeight.bold, color: Color(0xFF667085)))])]
      ]))),
    ]));
  }
}

// --- 10. MAIN SCREEN ---
class MainScreen extends StatefulWidget {
  const MainScreen({super.key});
  @override
  State<MainScreen> createState() => _MainScreenState();
}
class _MainScreenState extends State<MainScreen> {
  int _idx = 0;
  final List<Widget> _pgs = [const DashboardPage(), const HistoryPage(), const PaymentsPage(), const ProcessMapPage(), const ProfilePage()];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pgs[_idx],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _idx, type: BottomNavigationBarType.fixed, selectedItemColor: const Color(0xFFE65100), unselectedItemColor: Colors.grey,
        onTap: (i) => setState(() => _idx = i),
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home_outlined), label: 'Asosiy'),
          BottomNavigationBarItem(icon: Icon(Icons.history_outlined), label: 'Tarix'),
          BottomNavigationBarItem(icon: Icon(Icons.payments_outlined), label: 'To\'lovlar'),
          BottomNavigationBarItem(icon: Icon(Icons.grid_view_outlined), label: 'Xizmatlar'),
          BottomNavigationBarItem(icon: Icon(Icons.person_outline), label: 'Profil'),
        ],
      ),
    );
  }
}

// --- QOLGAN SAHIFALAR ---
class HistoryPage extends StatelessWidget { const HistoryPage({super.key}); @override Widget build(BuildContext context) => Scaffold(backgroundColor: const Color(0xFFF8F9FB), appBar: AppBar(title: const Text('To\'lovlar tarixi')), body: ListView(padding: const EdgeInsets.all(16), children: [_hItem('Korzinka', '14:20 · Oziq-ovqat', '- 145,000 UZS', Icons.shopping_basket_outlined, Colors.orange), _hItem('Oylik maosh', '10:05 · Tushum', '+ 8,500,000 UZS', Icons.account_balance_wallet_outlined, Colors.green, isInc: true)])); Widget _hItem(String t, String s, String a, IconData i, Color c, {bool isInc = false}) => Container(margin: const EdgeInsets.symmetric(vertical: 8), padding: const EdgeInsets.all(12), decoration: BoxDecoration(color: Colors.white, borderRadius: BorderRadius.circular(16)), child: ListTile(contentPadding: EdgeInsets.zero, leading: Container(padding: const EdgeInsets.all(10), decoration: BoxDecoration(color: c.withOpacity(0.1), borderRadius: BorderRadius.circular(12)), child: Icon(i, color: c)), title: Text(t, style: const TextStyle(fontWeight: FontWeight.bold)), subtitle: Text(s), trailing: Text(a, style: TextStyle(fontWeight: FontWeight.bold, color: isInc ? Colors.green : Colors.black)))); }
class ProfilePage extends StatelessWidget { const ProfilePage({super.key}); @override Widget build(BuildContext context) { return Scaffold(backgroundColor: Colors.white, body: SingleChildScrollView(child: Column(children: [const SizedBox(height: 50), const Center(child: Stack(children: [CircleAvatar(radius: 50, backgroundColor: Color(0xFFEAECF0), child: Icon(Icons.person, size: 50, color: Colors.grey)), Positioned(bottom: 0, right: 0, child: CircleAvatar(radius: 15, backgroundColor: Color(0xFFE65100), child: Icon(Icons.edit, color: Colors.white, size: 16)))])), const SizedBox(height: 16), const Text('Sarvar Pardayev', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const Text('+998 90 123 45 67', style: TextStyle(color: Colors.grey)), const SizedBox(height: 30), _item(Icons.person_outline, 'Shaxsix ma\'lumotlar', 'Ism, familiya va kontaktlar'), _item(Icons.security_outlined, 'Xavfsizlik', 'Biometrika, parolni o\'zgartirish'), const SizedBox(height: 30), Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: OutlinedButton.icon(onPressed: () => Navigator.pushAndRemoveUntil(context, MaterialPageRoute(builder: (c) => const LoginPage()), (r) => false), icon: const Icon(Icons.logout, color: Colors.red), label: const Text('Chiqish', style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold)), style: OutlinedButton.styleFrom(minimumSize: const Size(double.infinity, 54), side: const BorderSide(color: Colors.red)))), const SizedBox(height: 40)]))); } Widget _item(IconData i, String t, String s) => ListTile(leading: Icon(i, color: const Color(0xFFE65100)), title: Text(t), subtitle: Text(s, style: const TextStyle(fontSize: 12, color: Colors.grey)), trailing: const Icon(Icons.chevron_right, size: 20)); }
class SuccessPage extends StatelessWidget { final String amount; const SuccessPage({super.key, required this.amount}); @override Widget build(BuildContext context) { return Scaffold(backgroundColor: Colors.white, appBar: AppBar(title: const Text('Muvaffaqiyatli'), centerTitle: true), body: SingleChildScrollView(child: Column(children: [const SizedBox(height: 20), Center(child: CircleAvatar(radius: 40, backgroundColor: Colors.green.withOpacity(0.1), child: const Icon(Icons.check, color: Colors.green, size: 40))), const SizedBox(height: 24), const Text('To\'lov muvaffaqiyatli', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold)), const SizedBox(height: 32), Text('$amount UZS', style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.orange)), const SizedBox(height: 32), Container(margin: const EdgeInsets.symmetric(horizontal: 24), padding: const EdgeInsets.all(20), decoration: BoxDecoration(color: const Color(0xFFF9FAFB), borderRadius: BorderRadius.circular(16)), child: Column(children: [_row('Qabul qiluvchi', 'Sarvar Pardayev', b: true), const Divider(height: 30), _row('Sana va vaqt', '24.05.2024, 14:30'), const Divider(height: 30), _row('Tranzaksiya', 'TXN987654321', c: true)])), const SizedBox(height: 40), Padding(padding: const EdgeInsets.symmetric(horizontal: 24), child: ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => const ProcessMapPage())), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), minimumSize: const Size(double.infinity, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('Jarayon xaritasini ko\'rish', style: TextStyle(color: Colors.white)))), ]))); } Widget _row(String l, String v, {bool b = false, bool c = false}) => Row(mainAxisAlignment: MainAxisAlignment.spaceBetween, children: [Text(l, style: const TextStyle(color: Colors.grey, fontSize: 13)), Row(children: [Text(v, style: TextStyle(fontWeight: b ? FontWeight.bold : FontWeight.w500)), if (c) const Icon(Icons.copy, size: 14, color: Colors.orange)])]); }
class PaymentAmountPage extends StatefulWidget { const PaymentAmountPage({super.key}); @override State<PaymentAmountPage> createState() => _PaymentAmountPageState(); }
class _PaymentAmountPageState extends State<PaymentAmountPage> { final TextEditingController _c = TextEditingController(); @override Widget build(BuildContext context) { return Scaffold(appBar: AppBar(title: const Text('Summa')), body: Column(children: [Padding(padding: const EdgeInsets.all(40), child: TextField(controller: _c, keyboardType: TextInputType.number, textAlign: TextAlign.center, style: const TextStyle(fontSize: 32, fontWeight: FontWeight.bold, color: Colors.orange), decoration: const InputDecoration(suffixText: ' UZS'))), const Spacer(), Padding(padding: const EdgeInsets.all(16), child: ElevatedButton(onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (c) => SuccessPage(amount: _c.text))), style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFFE65100), minimumSize: const Size(double.infinity, 54), shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12))), child: const Text('Davom etish', style: TextStyle(color: Colors.white))))])); } }
