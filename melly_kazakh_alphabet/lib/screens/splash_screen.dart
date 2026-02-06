// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'language_select_screen.dart';
// import '../providers/auth_provider.dart';

// class SplashScreen extends StatefulWidget {
//   const SplashScreen({Key? key}) : super(key: key);
  
//   @override
//   _SplashScreenState createState() => _SplashScreenState();
// }

// class _SplashScreenState extends State<SplashScreen> {
  
//   @override
//   void initState() {
//     super.initState();
    
//     Future.delayed(const Duration(seconds: 2), () {
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const LanguageSelectScreen()),
//       );
//     });
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       body: Container(
//         decoration: const BoxDecoration(
//           gradient: LinearGradient(
//             begin: Alignment.topCenter,
//             end: Alignment.bottomCenter,
//             colors: [
//               Color(0xFF4CAF50),
//               Color(0xFF8BC34A),
//             ],
//           ),
//         ),
//         child: Center(
//           child: Column(
//             mainAxisAlignment: MainAxisAlignment.center,
//             children: [
//               const Text(
//                 'Melly',
//                 style: TextStyle(
//                   fontSize: 60,
//                   fontWeight: FontWeight.bold,
//                   color: Colors.white,
//                 ),
//               ),
//               const Text(
//                 'Қазақ әліпбиі',
//                 style: TextStyle(
//                   fontSize: 24,
//                   color: Colors.white,
//                 ),
//               ),
//               const SizedBox(height: 20),
//               const CircularProgressIndicator(
//                 valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
//               ),
//               const SizedBox(height: 20),
//               Text(
//                 'Жүктелуде...', //Загрузка...
//                 style: TextStyle(
//                   fontSize: 16,
//                   color: Colors.white.withOpacity(0.8),
//                 ),
//               ),
//             ],
//           ),
//         ),
//       ),
//     );
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'login_screen.dart';
import 'main_screen.dart';
import 'admin/admin_dashboard_screen.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);
  
  @override
  _SplashScreenState createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  
  @override
  void initState() {
    super.initState();
    
    WidgetsBinding.instance.addPostFrameCallback((_) async {
      await Future.delayed(const Duration(seconds: 2));
      
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      
      // 1. БАРЛЫҚ ДЕБАГ ТЕКСЕРУЛЕРІ
      print('🔍 === DEBUG SPLASH SCREEN START ===');
      print('📱 isAuthenticated: ${authProvider.isAuthenticated}');
      print('🔑 Token exists: ${authProvider.token != null ? "YES" : "NO"}');
      if (authProvider.token != null) {
        print('🔑 Token first 20 chars: ${authProvider.token!.substring(0, authProvider.token!.length < 20 ? authProvider.token!.length : 20)}...');
      }
      print('👤 User object: ${authProvider.user}');
      print('👑 isAdmin getter: ${authProvider.isAdmin}');
      
      if (authProvider.user != null) {
        print('📊 User role from object: ${authProvider.user!["role"]}');
        print('📊 User email: ${authProvider.user!["email"]}');
      }
      
      // SharedPreferences-тен рөлді тексеру
      try {
        final prefs = await Provider.of<AuthProvider>(context, listen: false).prefs;
        final savedRole = prefs.getString('role');
        final savedUser = prefs.getString('user');
        print('💾 Saved role from SharedPreferences: $savedRole');
        print('💾 Saved user from SharedPreferences: $savedUser');
      } catch (e) {
        print('❌ Error reading SharedPreferences: $e');
      }
      
      if (authProvider.isAuthenticated) {
        // 2. ТОКЕНДІ ТЕКСЕРУ
        print('🔄 Verifying token...');
        try {
          final isValid = await authProvider.verifyToken();
          print('✅ Token valid: $isValid');
          
          if (isValid) {
            // 3. АДМИН РӨЛІН ТЕКСЕРУ
            print('🔄 Checking admin role...');
            print('👑 isAdmin value: ${authProvider.isAdmin}');
            print('📋 User data for role check: ${authProvider.user}');
            
            if (authProvider.isAdmin) {
              print('🚀 Redirecting to ADMIN dashboard');
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const AdminDashboardScreen()),
              );
            } else {
              print('🚀 Redirecting to USER main screen');
              Navigator.pushReplacement(
                context,
                MaterialPageRoute(builder: (context) => const MainScreen()),
              );
            }
          } else {
            print('❌ Token is invalid, logging out...');
            await authProvider.logout();
            Navigator.pushReplacement(
              context,
              MaterialPageRoute(builder: (context) => const LoginScreen()),
            );
          }
        } catch (e) {
          print('❌ Error verifying token: $e');
          await authProvider.logout();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const LoginScreen()),
          );
        }
      } else {
        print('❌ User not authenticated, going to login');
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const LoginScreen()),
        );
      }
      
      print('🔍 === DEBUG SPLASH SCREEN END ===');
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [
              Color(0xFF4CAF50),
              Color(0xFF8BC34A),
            ],
          ),
        ),
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text(
                'Melly',
                style: TextStyle(
                  fontSize: 60,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
              const Text(
                'Қазақ әліпбиі',
                style: TextStyle(
                  fontSize: 24,
                  color: Colors.white,
                ),
              ),
              const SizedBox(height: 20),
              const CircularProgressIndicator(
                valueColor: AlwaysStoppedAnimation<Color>(Colors.white),
              ),
              const SizedBox(height: 20),
              Consumer<LanguageProvider>(
                builder: (context, languageProvider, child) {
                  return Text(
                    languageProvider.strings['loading'] ?? 'Жүктелуде...',
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white.withOpacity(0.8),
                    ),
                  );
                },
              ),
              const SizedBox(height: 10),
              Text(
                'v2.1.0 (Admin Panel Debug)',
                style: TextStyle(
                  fontSize: 12,
                  color: Colors.white.withOpacity(0.6),
                ),
              ),
              // Debug көрсеткіш
              const SizedBox(height: 20),
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.1),
                  borderRadius: BorderRadius.circular(10),
                ),
                child: const Text(
                  'Debug mode active',
                  style: TextStyle(
                    fontSize: 12,
                    color: Colors.white,
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}