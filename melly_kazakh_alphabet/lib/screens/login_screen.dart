// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'register_screen.dart';
// import 'main_screen.dart';
// import 'language_select_screen.dart';
// import '../providers/auth_provider.dart';
// import '../providers/language_provider.dart';

// class LoginScreen extends StatefulWidget {
//   const LoginScreen({Key? key}) : super(key: key);
  
//   @override
//   _LoginScreenState createState() => _LoginScreenState();
// }

// class _LoginScreenState extends State<LoginScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   bool _isLoading = false;
//   bool _obscurePassword = true;
  
//   Future<void> _login() async {
//     if (!_formKey.currentState!.validate()) return;
    
//     setState(() => _isLoading = true);
    
//     try {
//       final authProvider = Provider.of<AuthProvider>(context, listen: false);
//       await authProvider.login(
//         _emailController.text.trim(),
//         _passwordController.text.trim(),
//       );
      
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const MainScreen()),
//       );
//     } catch (e) {
//       final language = Provider.of<LanguageProvider>(context, listen: false).strings;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(language['login_error']!),
//           backgroundColor: Colors.red,
//         ),
//       );
//     } finally {
//       setState(() => _isLoading = false);
//     }
//   }
  
//   void _changeLanguage() {
//     showDialog(
//       context: context,
//       builder: (context) => AlertDialog(
//         title: Text(Provider.of<LanguageProvider>(context, listen: false).strings['select_language']!),
//         content: Column(
//           mainAxisSize: MainAxisSize.min,
//           children: [
//             ListTile(
//               title: const Text('Қазақша'),
//               leading: const Icon(Icons.language),
//               onTap: () {
//                 Provider.of<LanguageProvider>(context, listen: false).setLanguage('kazakh');
//                 Navigator.pop(context);
//               },
//             ),
//             ListTile(
//               title: const Text('Русский'),
//               leading: const Icon(Icons.language),
//               onTap: () {
//                 Provider.of<LanguageProvider>(context, listen: false).setLanguage('russian');
//                 Navigator.pop(context);
//               },
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   @override
//   Widget build(BuildContext context) {
//     final theme = Theme.of(context);
//     final language = Provider.of<LanguageProvider>(context);
//     final strings = language.strings;
    
//     return Scaffold(
//       body: LayoutBuilder(
//         builder: (context, constraints) {
//           return SingleChildScrollView(
//             child: ConstrainedBox(
//               constraints: BoxConstraints(
//                 minHeight: constraints.maxHeight,
//               ),
//               child: IntrinsicHeight(
//                 child: Container(
//                   decoration: BoxDecoration(
//                     gradient: LinearGradient(
//                       begin: Alignment.topCenter,
//                       end: Alignment.bottomCenter,
//                       colors: [
//                         theme.primaryColor,
//                         theme.colorScheme.secondary,
//                       ],
//                     ),
//                   ),
//                   child: Padding(
//                     padding: const EdgeInsets.all(20.0),
//                     child: Column(
//                       mainAxisAlignment: MainAxisAlignment.center,
//                       children: [
//                         // Кнопка смены языка в правом верхнем углу
//                         Align(
//                           alignment: Alignment.topRight,
//                           child: IconButton(
//                             icon: const Icon(Icons.language, color: Colors.white, size: 30),
//                             onPressed: _changeLanguage,
//                           ),
//                         ),
                        
//                         const SizedBox(height: 20),
                        
//                         Text(
//                           strings['app_title']!,
//                           style: TextStyle(
//                             fontSize: 36,
//                             fontWeight: FontWeight.bold,
//                             color: Colors.white,
//                           ),
//                         ),
                        
//                         const SizedBox(height: 40),
                        
//                         Expanded(
//                           child: Card(
//                             elevation: 8,
//                             shape: RoundedRectangleBorder(
//                               borderRadius: BorderRadius.circular(20),
//                             ),
//                             child: Padding(
//                               padding: const EdgeInsets.all(25.0),
//                               child: Form(
//                                 key: _formKey,
//                                 child: Column(
//                                   mainAxisAlignment: MainAxisAlignment.center,
//                                   children: [
//                                     Text(
//                                       strings['login_title']!,
//                                       style: TextStyle(
//                                         fontSize: 22,
//                                         fontWeight: FontWeight.bold,
//                                         color: theme.primaryColor,
//                                       ),
//                                     ),
//                                     const SizedBox(height: 25),
                                    
//                                     TextFormField(
//                                       controller: _emailController,
//                                       decoration: InputDecoration(
//                                         labelText: strings['email'],
//                                         hintText: strings['enter_email'],
//                                         prefixIcon: const Icon(Icons.email),
//                                         border: OutlineInputBorder(
//                                           borderRadius: BorderRadius.circular(10),
//                                         ),
//                                       ),
//                                       validator: (value) {
//                                         if (value == null || value.isEmpty) {
//                                           return strings['enter_email'];
//                                         }
//                                         if (!value.contains('@')) {
//                                           return strings['invalid_email'];
//                                         }
//                                         return null;
//                                       },
//                                     ),
                                    
//                                     const SizedBox(height: 20),
                                    
//                                     TextFormField(
//                                       controller: _passwordController,
//                                       obscureText: _obscurePassword,
//                                       decoration: InputDecoration(
//                                         labelText: strings['password'],
//                                         hintText: strings['enter_password'],
//                                         prefixIcon: const Icon(Icons.lock),
//                                         suffixIcon: IconButton(
//                                           icon: Icon(
//                                             _obscurePassword ? Icons.visibility : Icons.visibility_off,
//                                           ),
//                                           onPressed: () {
//                                             setState(() {
//                                               _obscurePassword = !_obscurePassword;
//                                             });
//                                           },
//                                         ),
//                                         border: OutlineInputBorder(
//                                           borderRadius: BorderRadius.circular(10),
//                                         ),
//                                       ),
//                                       validator: (value) {
//                                         if (value == null || value.isEmpty) {
//                                           return strings['enter_password'];
//                                         }
//                                         if (value.length < 6) {
//                                           return strings['password_length'];
//                                         }
//                                         return null;
//                                       },
//                                     ),
                                    
//                                     const SizedBox(height: 20),
                                    
//                                     SizedBox(
//                                       width: double.infinity,
//                                       height: 50,
//                                       child: ElevatedButton(
//                                         onPressed: _isLoading ? null : _login,
//                                         style: ElevatedButton.styleFrom(
//                                           backgroundColor: theme.primaryColor,
//                                           shape: RoundedRectangleBorder(
//                                             borderRadius: BorderRadius.circular(10),
//                                           ),
//                                         ),
//                                         child: _isLoading
//                                             ? const CircularProgressIndicator(color: Colors.white)
//                                             : Text(
//                                                 strings['login']!,
//                                                 style: const TextStyle(fontSize: 18, color: Colors.white),
//                                               ),
//                                       ),
//                                     ),
                                    
//                                     const SizedBox(height: 15),
                                    
//                                     TextButton(
//                                       onPressed: () {
//                                         // TODO: Реализовать восстановление пароля
//                                       },
//                                       child: Text(strings['forgot_password']!),
//                                     ),
                                    
//                                     const SizedBox(height: 15),
                                    
//                                     Divider(color: Colors.grey[300]),
                                    
//                                     const SizedBox(height: 15),
                                    
//                                     Text(
//                                       strings['no_account']!,
//                                       style: TextStyle(color: Colors.grey[600]),
//                                     ),
                                    
//                                     const SizedBox(height: 10),
                                    
//                                     OutlinedButton(
//                                       onPressed: () {
//                                         Navigator.push(
//                                           context,
//                                           MaterialPageRoute(
//                                             builder: (context) => const RegisterScreen(),
//                                           ),
//                                         );
//                                       },
//                                       style: OutlinedButton.styleFrom(
//                                         side: BorderSide(color: theme.primaryColor),
//                                         shape: RoundedRectangleBorder(
//                                           borderRadius: BorderRadius.circular(10),
//                                         ),
//                                       ),
//                                       child: Text(
//                                         strings['register']!,
//                                         style: TextStyle(
//                                           color: theme.primaryColor,
//                                           fontSize: 16,
//                                         ),
//                                       ),
//                                     ),
                                    
//                                     // Бос орын қосу
//                                     const SizedBox(height: 20),
//                                   ],
//                                 ),
//                               ),
//                             ),
//                           ),
//                         ),
                        
//                         // Кішірек экрандар үшін қосымша бос орын
//                         SizedBox(height: MediaQuery.of(context).viewInsets.bottom > 0 ? 20 : 0),
//                       ],
//                     ),
//                   ),
//                 ),
//               ),
//             ),
//           );
//         },
//       ),
//     );
//   }
  
//   @override
//   void dispose() {
//     _emailController.dispose();
//     _passwordController.dispose();
//     super.dispose();
//   }
// }

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'register_screen.dart';
import 'main_screen.dart';
import 'language_select_screen.dart';
import 'admin/admin_dashboard_screen.dart'; // ДОБАВЛЕНО
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({Key? key}) : super(key: key);
  
  @override
  _LoginScreenState createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;
  bool _obscurePassword = true;
  
  Future<void> _login() async {
    if (!_formKey.currentState!.validate()) return;
    
    setState(() => _isLoading = true);
    
    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      await authProvider.login(
        _emailController.text.trim(),
        _passwordController.text.trim(),
      );
      
      // ДОБАВЛЕНО: Проверка роли пользователя после логина
      if (authProvider.isAdmin) {
        // Если админ - перенаправляем на админ-панель
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => AdminDashboardScreen()),
        );
      } else {
        // Если обычный пользователь - на главный экран
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(builder: (context) => const MainScreen()),
        );
      }
    } catch (e) {
      final language = Provider.of<LanguageProvider>(context, listen: false).strings;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(language['login_error']!),
          backgroundColor: Colors.red,
        ),
      );
    } finally {
      setState(() => _isLoading = false);
    }
  }
  
  void _changeLanguage() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(Provider.of<LanguageProvider>(context, listen: false).strings['select_language']!),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('Қазақша'),
              leading: const Icon(Icons.language),
              onTap: () {
                Provider.of<LanguageProvider>(context, listen: false).setLanguage('kazakh');
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('Русский'),
              leading: const Icon(Icons.language),
              onTap: () {
                Provider.of<LanguageProvider>(context, listen: false).setLanguage('russian');
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }
  
  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final language = Provider.of<LanguageProvider>(context);
    final strings = language.strings;
    
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        theme.primaryColor,
                        theme.colorScheme.secondary,
                      ],
                    ),
                  ),
                  child: Padding(
                    padding: const EdgeInsets.all(20.0),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        // Кнопка смены языка в правом верхнем углу
                        Align(
                          alignment: Alignment.topRight,
                          child: IconButton(
                            icon: const Icon(Icons.language, color: Colors.white, size: 30),
                            onPressed: _changeLanguage,
                          ),
                        ),
                        
                        const SizedBox(height: 20),
                        
                        Text(
                          strings['app_title']!,
                          style: TextStyle(
                            fontSize: 36,
                            fontWeight: FontWeight.bold,
                            color: Colors.white,
                          ),
                        ),
                        
                        const SizedBox(height: 40),
                        
                        Expanded(
                          child: Card(
                            elevation: 8,
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            child: Padding(
                              padding: const EdgeInsets.all(25.0),
                              child: Form(
                                key: _formKey,
                                child: Column(
                                  mainAxisAlignment: MainAxisAlignment.center,
                                  children: [
                                    Text(
                                      strings['login_title']!,
                                      style: TextStyle(
                                        fontSize: 22,
                                        fontWeight: FontWeight.bold,
                                        color: theme.primaryColor,
                                      ),
                                    ),
                                    const SizedBox(height: 25),
                                    
                                    TextFormField(
                                      controller: _emailController,
                                      decoration: InputDecoration(
                                        labelText: strings['email'],
                                        hintText: strings['enter_email'],
                                        prefixIcon: const Icon(Icons.email),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return strings['enter_email'];
                                        }
                                        if (!value.contains('@')) {
                                          return strings['invalid_email'];
                                        }
                                        return null;
                                      },
                                    ),
                                    
                                    const SizedBox(height: 20),
                                    
                                    TextFormField(
                                      controller: _passwordController,
                                      obscureText: _obscurePassword,
                                      decoration: InputDecoration(
                                        labelText: strings['password'],
                                        hintText: strings['enter_password'],
                                        prefixIcon: const Icon(Icons.lock),
                                        suffixIcon: IconButton(
                                          icon: Icon(
                                            _obscurePassword ? Icons.visibility : Icons.visibility_off,
                                          ),
                                          onPressed: () {
                                            setState(() {
                                              _obscurePassword = !_obscurePassword;
                                            });
                                          },
                                        ),
                                        border: OutlineInputBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      validator: (value) {
                                        if (value == null || value.isEmpty) {
                                          return strings['enter_password'];
                                        }
                                        if (value.length < 6) {
                                          return strings['password_length'];
                                        }
                                        return null;
                                      },
                                    ),
                                    
                                    const SizedBox(height: 20),
                                    
                                    SizedBox(
                                      width: double.infinity,
                                      height: 50,
                                      child: ElevatedButton(
                                        onPressed: _isLoading ? null : _login,
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: theme.primaryColor,
                                          shape: RoundedRectangleBorder(
                                            borderRadius: BorderRadius.circular(10),
                                          ),
                                        ),
                                        child: _isLoading
                                            ? const CircularProgressIndicator(color: Colors.white)
                                            : Text(
                                                strings['login']!,
                                                style: const TextStyle(fontSize: 18, color: Colors.white),
                                              ),
                                      ),
                                    ),
                                    
                                    const SizedBox(height: 15),
                                    
                                    TextButton(
                                      onPressed: () {
                                        // TODO: Реализовать восстановление пароля
                                      },
                                      child: Text(strings['forgot_password']!),
                                    ),
                                    
                                    const SizedBox(height: 15),
                                    
                                    Divider(color: Colors.grey[300]),
                                    
                                    const SizedBox(height: 15),
                                    
                                    Text(
                                      strings['no_account']!,
                                      style: TextStyle(color: Colors.grey[600]),
                                    ),
                                    
                                    const SizedBox(height: 10),
                                    
                                    OutlinedButton(
                                      onPressed: () {
                                        Navigator.push(
                                          context,
                                          MaterialPageRoute(
                                            builder: (context) => const RegisterScreen(),
                                          ),
                                        );
                                      },
                                      style: OutlinedButton.styleFrom(
                                        side: BorderSide(color: theme.primaryColor),
                                        shape: RoundedRectangleBorder(
                                          borderRadius: BorderRadius.circular(10),
                                        ),
                                      ),
                                      child: Text(
                                        strings['register']!,
                                        style: TextStyle(
                                          color: theme.primaryColor,
                                          fontSize: 16,
                                        ),
                                      ),
                                    ),
                                    
                                    // ДОБАВЛЕНО: Секция для администратора
                                    const SizedBox(height: 20),
                                    const Divider(color: Colors.grey),
                                    const SizedBox(height: 10),
                                    Text(
                                      'Администратор үшін',
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[600],
                                        fontStyle: FontStyle.italic,
                                      ),
                                    ),
                                    const SizedBox(height: 5),
                                    Text(
                                      'admin@melly.kz',
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: Colors.blue[600],
                                      ),
                                    ),
                                    
                                    // Бос орын қосу
                                    const SizedBox(height: 20),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                        
                        // Кішірек экрандар үшін қосымша бос орын
                        SizedBox(height: MediaQuery.of(context).viewInsets.bottom > 0 ? 20 : 0),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
  
  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }
}