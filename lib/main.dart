
import 'package:flutter/material.dart';

void main() {
  runApp(const SmartParkingApp());
}

// RENKLER

const Color anaRenk = Color(0xFF176B87);
const Color koyuRenk = Color(0xFF123B50);
const Color arkaPlan = Color(0xFFF4F7FA);
const Color bosRenk = Color(0xFF27AE60);
const Color doluRenk = Color(0xFFE74C3C);

// KULLANICI ROLLERİ

enum UserRole {
  user,
  admin,
}

// KULLANICI MODELİ

class AppUser {
  final String name;
  final String email;
  final String password;
  final UserRole role;

  const AppUser({
    required this.name,
    required this.email,
    required this.password,
    required this.role,
  });
}

// OTOPARK MODELİ

class ParkingLot {
  String name;
  String address;
  int capacity;
  int occupied;
  final IconData icon;
  final String? ownerEmail;

  ParkingLot({
    required this.name,
    required this.address,
    required this.capacity,
    required this.occupied,
    required this.icon,
    this.ownerEmail,
  });

  int get free => capacity - occupied;

  double get occupancyRate =>
      capacity == 0 ? 0 : occupied / capacity;
}

// ÖRNEK KULLANICILAR

final List<AppUser> appUsers = [
  const AppUser(
    name: 'Normal Kullanıcı',
    email: 'user@gmail.com',
    password: '12345678',
    role: UserRole.user,
  ),
  const AppUser(
    name: 'Merkez Otopark Admin',
    email: 'merkez@smartparking.com',
    password: '12345678',
    role: UserRole.admin,
  ),
  const AppUser(
    name: 'AVM Otopark Admin',
    email: 'avm@smartparking.com',
    password: '12345678',
    role: UserRole.admin,
  ),
  const AppUser(
    name: 'Üniversite Otopark Admin',
    email: 'universite@smartparking.com',
    password: '12345678',
    role: UserRole.admin,
  ),
];

// ÖRNEK OTOPARKLAR

final List<ParkingLot> parkingLots = [
  ParkingLot(
    name: 'Merkez Otoparkı',
    address: 'Şehir Merkezi',
    capacity: 50,
    occupied: 32,
    icon: Icons.location_city,
    ownerEmail: 'merkez@smartparking.com',
  ),
  ParkingLot(
    name: 'AVM Otoparkı',
    address: 'Alışveriş Merkezi',
    capacity: 40,
    occupied: 33,
    icon: Icons.shopping_bag,
    ownerEmail: 'avm@smartparking.com',
  ),
  ParkingLot(
    name: 'Üniversite Otoparkı',
    address: 'Üniversite Kampüsü',
    capacity: 60,
    occupied: 35,
    icon: Icons.school,
    ownerEmail: 'universite@smartparking.com',
  ),
  ParkingLot(
    name: 'Hastane Otoparkı',
    address: 'Hastane Bölgesi',
    capacity: 30,
    occupied: 27,
    icon: Icons.local_hospital,
  ),
  ParkingLot(
    name: 'Stadyum Otoparkı',
    address: 'Spor Kompleksi',
    capacity: 45,
    occupied: 33,
    icon: Icons.stadium,
  ),
];

// ANA UYGULAMA

class SmartParkingApp extends StatelessWidget {
  const SmartParkingApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Smart Parking',
      theme: ThemeData(
        useMaterial3: true,
        colorScheme: ColorScheme.fromSeed(seedColor: anaRenk),
        scaffoldBackgroundColor: arkaPlan,
      ),
      home: const LoginScreen(),
    );
  }
}

// ORTAK GRADIENT BUTON

Widget gradientButton({
  required String text,
  required VoidCallback onPressed,
  IconData? icon,
}) {
  return Container(
    height: 55,
    decoration: BoxDecoration(
      gradient: const LinearGradient(
        colors: [anaRenk, koyuRenk],
      ),
      borderRadius: BorderRadius.circular(16),
      boxShadow: [
        BoxShadow(
          color: anaRenk.withValues(alpha: 0.25),
          blurRadius: 12,
          offset: const Offset(0, 5),
        ),
      ],
    ),
    child: Material(
      color: Colors.transparent,
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: onPressed,
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            if (icon != null) ...[
              Icon(icon, color: Colors.white),
              const SizedBox(width: 9),
            ],
            Text(
              text,
              style: const TextStyle(
                color: Colors.white,
                fontSize: 15,
                fontWeight: FontWeight.bold,
                letterSpacing: 1,
              ),
            ),
          ],
        ),
      ),
    ),
  );
}

// ORTAK GİRİŞ ALANI

Widget authField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  TextInputType? keyboardType,
  bool obscureText = false,
  Widget? suffixIcon,
}) {
  return TextField(
    controller: controller,
    keyboardType: keyboardType,
    obscureText: obscureText,
    decoration: InputDecoration(
      labelText: label,
      prefixIcon: Icon(icon, color: anaRenk),
      suffixIcon: suffixIcon,
      filled: true,
      fillColor: arkaPlan,
      contentPadding: const EdgeInsets.symmetric(
        vertical: 19,
        horizontal: 16,
      ),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: BorderSide(
          color: Colors.grey.withValues(alpha: 0.12),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16),
        borderSide: const BorderSide(
          color: anaRenk,
          width: 1.5,
        ),
      ),
    ),
  );
}

// GİRİŞ EKRANI

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  bool passwordVisible = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void login() {
    final email = emailController.text.trim();
    final password = passwordController.text;

    if (email.isEmpty || password.isEmpty) {
      showMessage('E-posta ve şifrenizi giriniz.');
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      showMessage('Geçerli bir e-posta adresi giriniz.');
      return;
    }

    AppUser? loggedInUser;

    for (final user in appUsers) {
      if (user.email.toLowerCase() == email.toLowerCase() &&
          user.password == password) {
        loggedInUser = user;
        break;
      }
    }

    if (loggedInUser == null) {
      showMessage('E-posta veya şifre hatalı.');
      return;
    }

    if (loggedInUser.role == UserRole.admin) {
      ParkingLot? managedLot;

      for (final lot in parkingLots) {
        if (lot.ownerEmail == loggedInUser.email) {
          managedLot = lot;
          break;
        }
      }

      if (managedLot == null) {
        showMessage('Yönetiminize atanmış otopark bulunamadı.');
        return;
      }

      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => AdminDashboardScreen(
            user: loggedInUser!,
            lot: managedLot!,
          ),
        ),
      );
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => HomeScreen(email: loggedInUser!.email),
        ),
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: arkaPlan,
      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(
              horizontal: 25,
              vertical: 25,
            ),
            child: Column(
              children: [
                const SizedBox(height: 15),
                Container(
                  height: 100,
                  width: 100,
                  decoration: BoxDecoration(
                    gradient: const LinearGradient(
                      colors: [anaRenk, koyuRenk],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                    borderRadius: BorderRadius.circular(30),
                    boxShadow: [
                      BoxShadow(
                        color: anaRenk.withValues(alpha: 0.25),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: const Icon(
                    Icons.local_parking,
                    color: Colors.white,
                    size: 60,
                  ),
                ),
                const SizedBox(height: 22),
                const Text(
                  'SMART PARKING',
                  style: TextStyle(
                    color: koyuRenk,
                    fontSize: 27,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 2,
                  ),
                ),
                const SizedBox(height: 8),
                const Text(
                  'Akıllı park, kolay ulaşım.',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 14,
                  ),
                ),
                const SizedBox(height: 38),
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(25),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(25),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 20,
                        offset: const Offset(0, 8),
                      ),
                    ],
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const Text(
                        'Hoş Geldiniz!',
                        style: TextStyle(
                          color: koyuRenk,
                          fontSize: 25,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      const SizedBox(height: 7),
                      const Text(
                        'Hesabınıza giriş yaparak devam edin.',
                        style: TextStyle(
                          color: Colors.grey,
                          fontSize: 13,
                        ),
                      ),
                      const SizedBox(height: 28),
                      authField(
                        controller: emailController,
                        label: 'E-posta adresi',
                        icon: Icons.email_outlined,
                        keyboardType: TextInputType.emailAddress,
                      ),
                      const SizedBox(height: 18),
                      authField(
                        controller: passwordController,
                        label: 'Şifre',
                        icon: Icons.lock_outline,
                        obscureText: !passwordVisible,
                        suffixIcon: IconButton(
                          icon: Icon(
                            passwordVisible
                                ? Icons.visibility
                                : Icons.visibility_off,
                            color: Colors.grey,
                          ),
                          onPressed: () {
                            setState(() {
                              passwordVisible = !passwordVisible;
                            });
                          },
                        ),
                      ),
                      const SizedBox(height: 12),
                      Align(
                        alignment: Alignment.centerRight,
                        child: TextButton(
                          onPressed: () {
                            showMessage(
                              'Şifremi unuttum özelliği henüz aktif değil.',
                            );
                          },
                          child: const Text(
                            'Şifremi Unuttum?',
                            style: TextStyle(
                              color: anaRenk,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ),
                      const SizedBox(height: 12),
                      gradientButton(
                        text: 'GİRİŞ YAP',
                        icon: Icons.login,
                        onPressed: login,
                      ),
                      const SizedBox(height: 25),
                      Row(
                        children: [
                          Expanded(
                            child: Divider(color: Colors.grey.shade300),
                          ),
                          const Padding(
                            padding: EdgeInsets.symmetric(horizontal: 12),
                            child: Text(
                              'VEYA',
                              style: TextStyle(
                                color: Colors.grey,
                                fontSize: 11,
                              ),
                            ),
                          ),
                          Expanded(
                            child: Divider(color: Colors.grey.shade300),
                          ),
                        ],
                      ),
                      const SizedBox(height: 18),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Text(
                            'Hesabınız yok mu?',
                            style: TextStyle(
                              color: Colors.grey,
                              fontSize: 13,
                            ),
                          ),
                          TextButton(
                            onPressed: () {
                              Navigator.push(
                                context,
                                MaterialPageRoute(
                                  builder: (_) => const RegisterScreen(),
                                ),
                              );
                            },
                            child: const Text(
                              'Kayıt Ol',
                              style: TextStyle(
                                color: anaRenk,
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 25),
                const Text(
                  'SMART PARKING © 2026',
                  style: TextStyle(
                    color: Colors.grey,
                    fontSize: 11,
                    letterSpacing: 1,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// KAYIT EKRANI

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();

  bool passwordVisible = false;
  bool confirmPasswordVisible = false;
  bool termsAccepted = false;

  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void register() {
    final name = nameController.text.trim();
    final email = emailController.text.trim();
    final password = passwordController.text;
    final confirmPassword = confirmPasswordController.text;

    if (name.isEmpty ||
        email.isEmpty ||
        password.isEmpty ||
        confirmPassword.isEmpty) {
      showMessage('Lütfen tüm alanları doldurunuz.');
      return;
    }

    if (!email.contains('@') || !email.contains('.')) {
      showMessage('Geçerli bir e-posta adresi giriniz.');
      return;
    }

    if (password.length < 8) {
      showMessage('Şifre en az 8 karakter olmalıdır.');
      return;
    }

    if (password != confirmPassword) {
      showMessage('Girdiğiniz şifreler eşleşmiyor.');
      return;
    }

    if (!termsAccepted) {
      showMessage('Devam etmek için koşulları kabul etmelisiniz.');
      return;
    }

    if (appUsers.any(
      (user) => user.email.toLowerCase() == email.toLowerCase(),
    )) {
      showMessage('Bu e-posta adresi zaten kayıtlı.');
      return;
    }

    appUsers.add(
      AppUser(
        name: name,
        email: email,
        password: password,
        role: UserRole.user,
      ),
    );

    showMessage('Kayıt tamamlandı. Giriş yapabilirsiniz.');
    Navigator.pop(context);
  }

  @override
  void dispose() {
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: arkaPlan,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(
            horizontal: 25,
            vertical: 15,
          ),
          child: Column(
            children: [
              Align(
                alignment: Alignment.centerLeft,
                child: IconButton(
                  onPressed: () => Navigator.pop(context),
                  icon: const Icon(
                    Icons.arrow_back_ios_new,
                    color: koyuRenk,
                  ),
                ),
              ),
              const SizedBox(height: 5),
              Container(
                height: 85,
                width: 85,
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [anaRenk, koyuRenk],
                  ),
                  borderRadius: BorderRadius.circular(26),
                  boxShadow: [
                    BoxShadow(
                      color: anaRenk.withValues(alpha: 0.22),
                      blurRadius: 17,
                      offset: const Offset(0, 6),
                    ),
                  ],
                ),
                child: const Icon(
                  Icons.person_add_alt_1,
                  color: Colors.white,
                  size: 45,
                ),
              ),
              const SizedBox(height: 20),
              const Text(
                'Aramıza Katıl!',
                style: TextStyle(
                  color: koyuRenk,
                  fontSize: 27,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 7),
              const Text(
                'Hemen hesabını oluştur ve keşfetmeye başla.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 30),
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(25),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: 0.04),
                      blurRadius: 20,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    const Text(
                      'Hesap Bilgileri',
                      style: TextStyle(
                        color: koyuRenk,
                        fontSize: 22,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    const SizedBox(height: 7),
                    const Text(
                      'Bilgilerinizi girerek kayıt işlemini tamamlayın.',
                      style: TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 25),
                    authField(
                      controller: nameController,
                      label: 'Ad Soyad',
                      icon: Icons.person_outline,
                    ),
                    const SizedBox(height: 16),
                    authField(
                      controller: emailController,
                      label: 'E-posta adresi',
                      icon: Icons.email_outlined,
                      keyboardType: TextInputType.emailAddress,
                    ),
                    const SizedBox(height: 16),
                    authField(
                      controller: passwordController,
                      label: 'Şifre (En az 8 karakter)',
                      icon: Icons.lock_outline,
                      obscureText: !passwordVisible,
                      suffixIcon: IconButton(
                        icon: Icon(
                          passwordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            passwordVisible = !passwordVisible;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    authField(
                      controller: confirmPasswordController,
                      label: 'Şifre Tekrar',
                      icon: Icons.lock_reset_outlined,
                      obscureText: !confirmPasswordVisible,
                      suffixIcon: IconButton(
                        icon: Icon(
                          confirmPasswordVisible
                              ? Icons.visibility
                              : Icons.visibility_off,
                          color: Colors.grey,
                        ),
                        onPressed: () {
                          setState(() {
                            confirmPasswordVisible =
                                !confirmPasswordVisible;
                          });
                        },
                      ),
                    ),
                    const SizedBox(height: 15),
                    CheckboxListTile(
                      value: termsAccepted,
                      onChanged: (value) {
                        setState(() {
                          termsAccepted = value ?? false;
                        });
                      },
                      contentPadding: EdgeInsets.zero,
                      controlAffinity: ListTileControlAffinity.leading,
                      activeColor: anaRenk,
                      title: const Text(
                        'Kullanım koşullarını kabul ediyorum.',
                        style: TextStyle(
                          color: koyuRenk,
                          fontSize: 12,
                        ),
                      ),
                    ),
                    const SizedBox(height: 15),
                    gradientButton(
                      text: 'HESAP OLUŞTUR',
                      icon: Icons.person_add_alt_1,
                      onPressed: register,
                    ),
                    const SizedBox(height: 18),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        const Text(
                          'Zaten hesabınız var mı?',
                          style: TextStyle(
                            color: Colors.grey,
                            fontSize: 12,
                          ),
                        ),
                        TextButton(
                          onPressed: () => Navigator.pop(context),
                          child: const Text(
                            'Giriş Yap',
                            style: TextStyle(
                              color: anaRenk,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 25),
            ],
          ),
        ),
      ),
    );
  }
}

// NORMAL KULLANICI ANA SAYFASI

class HomeScreen extends StatefulWidget {
  final String email;

  const HomeScreen({
    super.key,
    required this.email,
  });

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int selectedIndex = 0;

  int get totalCapacity =>
      parkingLots.fold(0, (sum, lot) => sum + lot.capacity);

  int get totalOccupied =>
      parkingLots.fold(0, (sum, lot) => sum + lot.occupied);

  int get totalFree =>
      parkingLots.fold(0, (sum, lot) => sum + lot.free);

  @override
  Widget build(BuildContext context) {
    final pages = [
      dashboard(),
      parkingList(),
      profilePage(),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Smart Parking',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            onPressed: () {},
            icon: const Icon(Icons.notifications_none),
          ),
        ],
      ),
      body: pages[selectedIndex],
      bottomNavigationBar: NavigationBar(
        selectedIndex: selectedIndex,
        onDestinationSelected: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Ana Sayfa',
          ),
          NavigationDestination(
            icon: Icon(Icons.local_parking),
            label: 'Otoparklar',
          ),
          NavigationDestination(
            icon: Icon(Icons.person_outline),
            label: 'Profil',
          ),
        ],
      ),
    );
  }

  Widget dashboard() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Hoş Geldiniz!',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 5),
        Text(
          widget.email,
          style: const TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 22),
        Container(
          padding: const EdgeInsets.all(22),
          decoration: BoxDecoration(
            gradient: const LinearGradient(
              colors: [anaRenk, koyuRenk],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(20),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              const Text(
                'TOPLAM BOŞ PARK YERİ',
                style: TextStyle(color: Colors.white70),
              ),
              const SizedBox(height: 8),
              Text(
                '$totalFree',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 44,
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                'Toplam kapasite: $totalCapacity araç',
                style: const TextStyle(color: Colors.white70),
              ),
            ],
          ),
        ),
        const SizedBox(height: 18),
        Row(
          children: [
            Expanded(
              child: summaryCard(
                'Boş Yer',
                totalFree,
                bosRenk,
                Icons.check_circle_outline,
              ),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: summaryCard(
                'Dolu Yer',
                totalOccupied,
                doluRenk,
                Icons.directions_car,
              ),
            ),
          ],
        ),
        const SizedBox(height: 28),
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text(
              'Otoparklar',
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            TextButton(
              onPressed: () {
                setState(() {
                  selectedIndex = 1;
                });
              },
              child: const Text('Tümünü Gör'),
            ),
          ],
        ),
        ...parkingLots.take(3).map((lot) => parkingCard(lot)),
      ],
    );
  }

  Widget summaryCard(
    String title,
    int value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(height: 10),
          Text(
            '$value',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          Text(
            title,
            style: const TextStyle(color: Colors.grey),
          ),
        ],
      ),
    );
  }

  Widget parkingList() {
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        const Text(
          'Otoparklar',
          style: TextStyle(
            fontSize: 25,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        const Text(
          'Size uygun otoparkı seçerek park yerlerini inceleyin.',
          style: TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 20),
        ...parkingLots.map((lot) => parkingCard(lot)),
      ],
    );
  }

  Widget parkingCard(ParkingLot lot) {
    final color = lot.free > 0 ? bosRenk : doluRenk;

    return Card(
      color: Colors.white,
      elevation: 1,
      margin: const EdgeInsets.only(bottom: 14),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (_) => ParkingDetailScreen(lot: lot),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Row(
            children: [
              CircleAvatar(
                radius: 27,
                backgroundColor: const Color(0xFFE5F1F5),
                child: Icon(lot.icon, color: anaRenk, size: 28),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      lot.name,
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        fontSize: 15,
                      ),
                    ),
                    const SizedBox(height: 5),
                    Text(
                      lot.address,
                      style: const TextStyle(
                        color: Colors.grey,
                        fontSize: 12,
                      ),
                    ),
                    const SizedBox(height: 9),
                    ClipRRect(
                      borderRadius: BorderRadius.circular(10),
                      child: LinearProgressIndicator(
                        value: lot.occupancyRate,
                        minHeight: 7,
                        backgroundColor: const Color(0xFFEEEEEE),
                        color: doluRenk,
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Column(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(
                    '${lot.free} / ${lot.capacity}',
                    style: TextStyle(
                      color: color,
                      fontWeight: FontWeight.bold,
                      fontSize: 16,
                    ),
                  ),
                  const Text(
                    'Boş yer',
                    style: TextStyle(
                      color: Colors.grey,
                      fontSize: 11,
                    ),
                  ),
                  const Icon(
                    Icons.chevron_right,
                    color: Colors.grey,
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget profilePage() {
    return ListView(
      padding: const EdgeInsets.all(24),
      children: [
        const SizedBox(height: 20),
        const CircleAvatar(
          radius: 50,
          backgroundColor: Color(0xFFE2F0F5),
          child: Icon(Icons.person, size: 55, color: anaRenk),
        ),
        const SizedBox(height: 20),
        const Text(
          'Kullanıcı Profili',
          textAlign: TextAlign.center,
          style: TextStyle(
            fontSize: 23,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 8),
        Text(
          widget.email,
          textAlign: TextAlign.center,
          style: const TextStyle(color: Colors.grey),
        ),
        const SizedBox(height: 35),
        const ListTile(
          leading: Icon(Icons.person_outline, color: anaRenk),
          title: Text('Hesap Bilgileri'),
          trailing: Icon(Icons.chevron_right),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.notifications_outlined, color: anaRenk),
          title: Text('Bildirimler'),
          trailing: Icon(Icons.chevron_right),
        ),
        const Divider(),
        const ListTile(
          leading: Icon(Icons.settings_outlined, color: anaRenk),
          title: Text('Ayarlar'),
          trailing: Icon(Icons.chevron_right),
        ),
        const Divider(),
        const SizedBox(height: 25),
        ElevatedButton.icon(
          onPressed: () {
            Navigator.pushAndRemoveUntil(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginScreen(),
              ),
              (route) => false,
            );
          },
          icon: const Icon(Icons.logout),
          label: const Text('Çıkış Yap'),
          style: ElevatedButton.styleFrom(
            backgroundColor: const Color(0xFFFCE8E6),
            foregroundColor: doluRenk,
            padding: const EdgeInsets.all(15),
          ),
        ),
      ],
    );
  }
}

// ADMIN YÖNETİM PANELİ

class AdminDashboardScreen extends StatefulWidget {
  final AppUser user;
  final ParkingLot lot;

  const AdminDashboardScreen({
    super.key,
    required this.user,
    required this.lot,
  });

  @override
  State<AdminDashboardScreen> createState() =>
      _AdminDashboardScreenState();
}

class _AdminDashboardScreenState extends State<AdminDashboardScreen> {
  void showMessage(String message) {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(message)),
    );
  }

  void changeCapacity(int amount) {
    setState(() {
      final newCapacity = widget.lot.capacity + amount;

      if (newCapacity < widget.lot.occupied) {
        showMessage('Kapasite dolu araç sayısından az olamaz.');
        return;
      }

      if (newCapacity < 1) {
        showMessage('Kapasite en az 1 olmalıdır.');
        return;
      }

      widget.lot.capacity = newCapacity;
    });
  }

  void changeOccupied(int amount) {
    setState(() {
      final newOccupied = widget.lot.occupied + amount;

      if (newOccupied < 0 || newOccupied > widget.lot.capacity) {
        showMessage('Geçersiz park yeri sayısı.');
        return;
      }

      widget.lot.occupied = newOccupied;
    });
  }

  Future<void> editParkingInfo() async {
    final nameController =
        TextEditingController(text: widget.lot.name);
    final addressController =
        TextEditingController(text: widget.lot.address);

    final result = await showDialog<bool>(
      context: context,
      builder: (dialogContext) {
        return AlertDialog(
          title: const Text('Otopark Bilgilerini Düzenle'),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: 'Otopark adı',
                ),
              ),
              const SizedBox(height: 12),
              TextField(
                controller: addressController,
                decoration: const InputDecoration(
                  labelText: 'Adres',
                ),
              ),
            ],
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.pop(dialogContext, false),
              child: const Text('İptal'),
            ),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(dialogContext, true);
              },
              child: const Text('Kaydet'),
            ),
          ],
        );
      },
    );

    if (result == true) {
      final name = nameController.text.trim();
      final address = addressController.text.trim();

      if (name.isEmpty || address.isEmpty) {
        showMessage('Otopark adı ve adresi boş bırakılamaz.');
      } else {
        setState(() {
          widget.lot.name = name;
          widget.lot.address = address;
        });

        showMessage('Otopark bilgileri güncellendi.');
      }
    }

    nameController.dispose();
    addressController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final lot = widget.lot;

    return Scaffold(
      appBar: AppBar(
        title: const Text(
          'Yönetici Paneli',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        actions: [
          IconButton(
            tooltip: 'Çıkış Yap',
            icon: const Icon(Icons.logout),
            onPressed: () {
              Navigator.pushAndRemoveUntil(
                context,
                MaterialPageRoute(
                  builder: (_) => const LoginScreen(),
                ),
                (route) => false,
              );
            },
          ),
        ],
      ),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          const Text(
            'Hoş Geldiniz!',
            style: TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: koyuRenk,
            ),
          ),
          const SizedBox(height: 5),
          Text(
            widget.user.name,
            style: const TextStyle(color: Colors.grey),
          ),
          const SizedBox(height: 22),
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(
              gradient: const LinearGradient(
                colors: [anaRenk, koyuRenk],
              ),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Icon(lot.icon, color: Colors.white, size: 35),
                const SizedBox(height: 15),
                Text(
                  lot.name,
                  style: const TextStyle(
                    color: Colors.white,
                    fontSize: 23,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 5),
                Text(
                  lot.address,
                  style: const TextStyle(color: Colors.white70),
                ),
                const SizedBox(height: 15),
                const Text(
                  'Yöneticisi olduğunuz otopark',
                  style: TextStyle(color: Colors.white70),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          Row(
            children: [
              Expanded(
                child: adminStatCard(
                  'Toplam Kapasite',
                  lot.capacity,
                  anaRenk,
                  Icons.local_parking,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: adminStatCard(
                  'Boş Yer',
                  lot.free,
                  bosRenk,
                  Icons.check_circle_outline,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          adminStatCard(
            'Dolu Park Yeri',
            lot.occupied,
            doluRenk,
            Icons.directions_car,
          ),
          const SizedBox(height: 28),
          const Text(
            'Yönetim İşlemleri',
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: koyuRenk,
            ),
          ),
          const SizedBox(height: 12),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(Icons.edit, color: anaRenk),
              title: const Text('Otopark Bilgilerini Düzenle'),
              subtitle: const Text('Ad ve adres bilgilerini değiştir.'),
              trailing: const Icon(Icons.chevron_right),
              onTap: editParkingInfo,
            ),
          ),
          const SizedBox(height: 12),
          const Text(
            'Park Yeri Kapasitesi',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: koyuRenk,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Expanded(
                    child: Text('Toplam park yeri'),
                  ),
                  IconButton(
                    onPressed: () => changeCapacity(-1),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text(
                    '${lot.capacity}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  IconButton(
                    onPressed: () => changeCapacity(1),
                    icon: const Icon(
                      Icons.add_circle_outline,
                      color: anaRenk,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'Park Yeri Durumları',
            style: TextStyle(
              fontSize: 16,
              fontWeight: FontWeight.bold,
              color: koyuRenk,
            ),
          ),
          const SizedBox(height: 8),
          Card(
            color: Colors.white,
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Row(
                children: [
                  const Expanded(
                    child: Text('Dolu park yeri'),
                  ),
                  IconButton(
                    onPressed: () => changeOccupied(-1),
                    icon: const Icon(Icons.remove_circle_outline),
                  ),
                  Text(
                    '${lot.occupied}',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                      color: doluRenk,
                    ),
                  ),
                  IconButton(
                    onPressed: () => changeOccupied(1),
                    icon: const Icon(
                      Icons.add_circle_outline,
                      color: anaRenk,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          Card(
            color: Colors.white,
            child: ListTile(
              leading: const Icon(
                Icons.visibility,
                color: anaRenk,
              ),
              title: const Text('Park Yerlerini Görüntüle'),
              subtitle: const Text(
                'Otoparkınızın mevcut durumunu inceleyin.',
              ),
              trailing: const Icon(Icons.chevron_right),
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => ParkingDetailScreen(lot: lot),
                  ),
                ).then((_) {
                  setState(() {});
                });
              },
            ),
          ),
          const SizedBox(height: 15),
          const Text(
            'Not: Yaptığınız değişiklikler şimdilik uygulama belleğinde tutulur. '
            'Uygulamayı kapattığınızda sıfırlanır.',
            style: TextStyle(
              color: Colors.grey,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget adminStatCard(
    String title,
    int value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 30),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '$value',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: color,
                  ),
                ),
                Text(
                  title,
                  style: const TextStyle(
                    color: Colors.grey,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// OTOPARK DETAY EKRANI

class ParkingDetailScreen extends StatefulWidget {
  final ParkingLot lot;

  const ParkingDetailScreen({
    super.key,
    required this.lot,
  });

  @override
  State<ParkingDetailScreen> createState() =>
      _ParkingDetailScreenState();
}

class _ParkingDetailScreenState extends State<ParkingDetailScreen> {
  int selectedZone = 0;
  int selectedFilter = 0;

  final List<String> zones = ['A', 'B', 'C', 'D', 'E', 'F'];

  int get zoneStart =>
      selectedZone * widget.lot.capacity ~/ zones.length;

  int get zoneEnd =>
      (selectedZone + 1) * widget.lot.capacity ~/ zones.length;

  int get zoneCapacity => zoneEnd - zoneStart;

  bool isOccupied(int index) {
    if (widget.lot.capacity == 0) return false;

    final before =
        (index * widget.lot.occupied) ~/ widget.lot.capacity;

    final after =
        ((index + 1) * widget.lot.occupied) ~/ widget.lot.capacity;

    return after > before;
  }

  int get zoneOccupied {
    int count = 0;

    for (int i = zoneStart; i < zoneEnd; i++) {
      if (isOccupied(i)) {
        count++;
      }
    }

    return count;
  }

  int get zoneFree => zoneCapacity - zoneOccupied;

  List<int> get filteredPlaces {
    final places = <int>[];

    for (int i = zoneStart; i < zoneEnd; i++) {
      final occupied = isOccupied(i);

      if (selectedFilter == 0 ||
          (selectedFilter == 1 && !occupied) ||
          (selectedFilter == 2 && occupied)) {
        places.add(i);
      }
    }

    return places;
  }

  @override
  Widget build(BuildContext context) {
    final places = filteredPlaces;

    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.lot.name,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                widget.lot.address,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 14,
                ),
              ),
              const SizedBox(height: 14),
              Row(
                children: [
                  Expanded(
                    child: detailSummary(
                      'Boş',
                      widget.lot.free,
                      bosRenk,
                      Icons.check_circle_outline,
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: detailSummary(
                      'Dolu',
                      widget.lot.occupied,
                      doluRenk,
                      Icons.directions_car,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 20),
              const Text(
                'Park Yerleri',
                style: TextStyle(
                  fontSize: 21,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 5),
              const Text(
                'Görüntülemek istediğiniz bölgeyi seçin.',
                style: TextStyle(
                  color: Colors.grey,
                  fontSize: 13,
                ),
              ),
              const SizedBox(height: 13),
              SizedBox(
                height: 43,
                child: ListView.separated(
                  scrollDirection: Axis.horizontal,
                  itemCount: zones.length,
                  separatorBuilder: (context, index) =>
                      const SizedBox(width: 8),
                  itemBuilder: (context, index) {
                    final selected = selectedZone == index;

                    return ChoiceChip(
                      label: Text('${zones[index]} Bölgesi'),
                      selected: selected,
                      showCheckmark: false,
                      selectedColor: anaRenk,
                      backgroundColor: Colors.white,
                      side: BorderSide(
                        color: selected
                            ? anaRenk
                            : Colors.grey.shade300,
                      ),
                      labelStyle: TextStyle(
                        color: selected ? Colors.white : koyuRenk,
                        fontWeight: FontWeight.bold,
                      ),
                      onSelected: (_) {
                        setState(() {
                          selectedZone = index;
                        });
                      },
                    );
                  },
                ),
              ),
              const SizedBox(height: 13),
              Container(
                padding: const EdgeInsets.symmetric(
                  vertical: 13,
                  horizontal: 8,
                ),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(15),
                ),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceAround,
                  children: [
                    zoneInfo('Toplam', zoneCapacity, anaRenk),
                    zoneInfo('Boş', zoneFree, bosRenk),
                    zoneInfo('Dolu', zoneOccupied, doluRenk),
                  ],
                ),
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(
                    child: filterButton(
                      'Tümü',
                      0,
                      Icons.grid_view,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: filterButton(
                      'Boş',
                      1,
                      Icons.check_circle_outline,
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: filterButton(
                      'Dolu',
                      2,
                      Icons.directions_car,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 13),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${zones[selectedZone]} Bölgesi',
                    style: const TextStyle(
                      color: koyuRenk,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    '${places.length} park yeri',
                    style: const TextStyle(
                      color: Colors.grey,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 12),
              Expanded(
                child: places.isEmpty
                    ? Center(
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(
                              selectedFilter == 1
                                  ? Icons.check_circle_outline
                                  : Icons.directions_car,
                              size: 55,
                              color: Colors.grey.shade400,
                            ),
                            const SizedBox(height: 12),
                            Text(
                              selectedFilter == 1
                                  ? 'Bu bölgede boş park yeri bulunmuyor.'
                                  : 'Bu bölgede dolu park yeri bulunmuyor.',
                              textAlign: TextAlign.center,
                              style: const TextStyle(
                                color: Colors.grey,
                                fontSize: 14,
                              ),
                            ),
                          ],
                        ),
                      )
                    : GridView.builder(
                        padding: const EdgeInsets.only(bottom: 5),
                        itemCount: places.length,
                        gridDelegate:
                            const SliverGridDelegateWithFixedCrossAxisCount(
                          crossAxisCount: 5,
                          crossAxisSpacing: 9,
                          mainAxisSpacing: 9,
                          childAspectRatio: 1,
                        ),
                        itemBuilder: (context, index) {
                          final globalIndex = places[index];
                          final occupied = isOccupied(globalIndex);
                          final color = occupied ? doluRenk : bosRenk;

                          return AnimatedContainer(
                            duration: const Duration(milliseconds: 250),
                            decoration: BoxDecoration(
                              color: color.withValues(alpha: 0.10),
                              borderRadius: BorderRadius.circular(13),
                              border: Border.all(
                                color: color,
                                width: 1.4,
                              ),
                            ),
                            child: Column(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  occupied
                                      ? Icons.directions_car
                                      : Icons.local_parking,
                                  color: color,
                                  size: 23,
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${zones[selectedZone]}${globalIndex - zoneStart + 1}',
                                  style: TextStyle(
                                    color: color,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 13,
                                  ),
                                ),
                                Text(
                                  occupied ? 'Dolu' : 'Boş',
                                  style: TextStyle(
                                    color: color,
                                    fontSize: 10,
                                  ),
                                ),
                              ],
                            ),
                          );
                        },
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget filterButton(String title, int index, IconData icon) {
    final selected = selectedFilter == index;

    final color = index == 1
        ? bosRenk
        : index == 2
            ? doluRenk
            : anaRenk;

    return ElevatedButton(
      onPressed: () {
        setState(() {
          selectedFilter = index;
        });
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: selected ? color : Colors.white,
        foregroundColor: selected ? Colors.white : color,
        elevation: selected ? 2 : 0,
        padding: const EdgeInsets.symmetric(vertical: 12),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(12),
          side: BorderSide(color: color),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, size: 17),
          const SizedBox(width: 5),
          Text(
            title,
            style: const TextStyle(
              fontWeight: FontWeight.bold,
              fontSize: 12,
            ),
          ),
        ],
      ),
    );
  }

  Widget detailSummary(
    String title,
    int value,
    Color color,
    IconData icon,
  ) {
    return Container(
      padding: const EdgeInsets.all(13),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 27),
          const SizedBox(width: 10),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '$value',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              Text(
                title,
                style: const TextStyle(
                  color: Colors.grey,
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget zoneInfo(String title, int value, Color color) {
    return Column(
      children: [
        Text(
          '$value',
          style: TextStyle(
            fontSize: 21,
            fontWeight: FontWeight.bold,
            color: color,
          ),
        ),
        const SizedBox(height: 3),
        Text(
          title,
          style: const TextStyle(
            color: Colors.grey,
            fontSize: 12,
          ),
        ),
      ],
    );
  }
}
