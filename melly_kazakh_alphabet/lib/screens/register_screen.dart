// import 'package:flutter/material.dart';
// import 'package:provider/provider.dart';
// import 'login_screen.dart';
// import '../providers/auth_provider.dart';
// import '../providers/language_provider.dart';
// import '../providers/theme_provider.dart';

// class RegisterScreen extends StatefulWidget {
//   const RegisterScreen({Key? key}) : super(key: key);
  
//   @override
//   _RegisterScreenState createState() => _RegisterScreenState();
// }

// class _RegisterScreenState extends State<RegisterScreen> {
//   final _formKey = GlobalKey<FormState>();
//   final _usernameController = TextEditingController();
//   final _emailController = TextEditingController();
//   final _passwordController = TextEditingController();
//   final _confirmPasswordController = TextEditingController();
//   String _selectedTheme = 'unisex';
//   bool _isLoading = false;
//   bool _obscurePassword = true;
//   bool _obscureConfirmPassword = true;
  
//   Future<void> _register() async {
//     if (!_formKey.currentState!.validate()) return;
//     if (_passwordController.text != _confirmPasswordController.text) {
//       final language = Provider.of<LanguageProvider>(context, listen: false).strings;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(language['passwords_not_match']!),
//           backgroundColor: Colors.red,
//         ),
//       );
//       return;
//     }
    
//     setState(() => _isLoading = true);
    
//     try {
//       final authProvider = Provider.of<AuthProvider>(context, listen: false);
//       await authProvider.register(
//         _usernameController.text.trim(),
//         _emailController.text.trim(),
//         _passwordController.text.trim(),
//         _selectedTheme,
//       );
      
//       final language = Provider.of<LanguageProvider>(context, listen: false).strings;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(language['registration_success']!),
//           backgroundColor: Colors.green,
//         ),
//       );
      
//       Navigator.pushReplacement(
//         context,
//         MaterialPageRoute(builder: (context) => const LoginScreen()),
//       );
//     } catch (e) {
//       final language = Provider.of<LanguageProvider>(context, listen: false).strings;
//       ScaffoldMessenger.of(context).showSnackBar(
//         SnackBar(
//           content: Text(language['register_error']!),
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
//     final language = Provider.of<LanguageProvider>(context);
//     final themeProvider = Provider.of<ThemeProvider>(context);
//     final strings = language.strings;
    
//     return Scaffold(
//       appBar: AppBar(
//         title: Text(strings['register_title']!),
//         leading: IconButton(
//           icon: const Icon(Icons.arrow_back),
//           onPressed: () => Navigator.pop(context),
//         ),
//         actions: [
//           IconButton(
//             icon: const Icon(Icons.language),
//             onPressed: _changeLanguage,
//           ),
//         ],
//       ),
//       body: SingleChildScrollView(
//         child: Padding(
//           padding: const EdgeInsets.all(20.0),
//           child: Form(
//             key: _formKey,
//             child: Column(
//               children: [
//                 TextFormField(
//                   controller: _usernameController,
//                   decoration: InputDecoration(
//                     labelText: strings['username'],
//                     hintText: strings['enter_username'],
//                     prefixIcon: const Icon(Icons.person),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return strings['enter_username'];
//                     }
//                     if (value.length < 3) {
//                       return strings['username_length'];
//                     }
//                     return null;
//                   },
//                 ),
                
//                 const SizedBox(height: 20),
                
//                 TextFormField(
//                   controller: _emailController,
//                   decoration: InputDecoration(
//                     labelText: strings['email'],
//                     hintText: strings['enter_email'],
//                     prefixIcon: const Icon(Icons.email),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return strings['enter_email'];
//                     }
//                     if (!value.contains('@')) {
//                       return strings['invalid_email'];
//                     }
//                     return null;
//                   },
//                 ),
                
//                 const SizedBox(height: 20),
                
//                 TextFormField(
//                   controller: _passwordController,
//                   obscureText: _obscurePassword,
//                   decoration: InputDecoration(
//                     labelText: strings['password'],
//                     hintText: strings['enter_password'],
//                     prefixIcon: const Icon(Icons.lock),
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         _obscurePassword ? Icons.visibility : Icons.visibility_off,
//                       ),
//                       onPressed: () {
//                         setState(() {
//                           _obscurePassword = !_obscurePassword;
//                         });
//                       },
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return strings['enter_password'];
//                     }
//                     if (value.length < 6) {
//                       return strings['password_length'];
//                     }
//                     return null;
//                   },
//                 ),
                
//                 const SizedBox(height: 20),
                
//                 TextFormField(
//                   controller: _confirmPasswordController,
//                   obscureText: _obscureConfirmPassword,
//                   decoration: InputDecoration(
//                     labelText: strings['confirm_password'],
//                     hintText: strings['enter_confirm_password'],
//                     prefixIcon: const Icon(Icons.lock_outline),
//                     suffixIcon: IconButton(
//                       icon: Icon(
//                         _obscureConfirmPassword ? Icons.visibility : Icons.visibility_off,
//                       ),
//                       onPressed: () {
//                         setState(() {
//                           _obscureConfirmPassword = !_obscureConfirmPassword;
//                         });
//                       },
//                     ),
//                     border: OutlineInputBorder(
//                       borderRadius: BorderRadius.circular(10),
//                     ),
//                   ),
//                   validator: (value) {
//                     if (value == null || value.isEmpty) {
//                       return strings['enter_confirm_password'];
//                     }
//                     return null;
//                   },
//                 ),
                
//                 const SizedBox(height: 25),
                
//                 Text(
//                   strings['select_theme']!,
//                   style: TextStyle(
//                     fontSize: 16,
//                     fontWeight: FontWeight.bold,
//                     color: Theme.of(context).primaryColor,
//                   ),
//                 ),
                
//                 const SizedBox(height: 15),
                
//                 Row(
//                   mainAxisAlignment: MainAxisAlignment.spaceEvenly,
//                   children: [
//                     _buildThemeOption('boy', strings['boy_theme']!, Icons.boy, themeProvider),
//                     _buildThemeOption('girl', strings['girl_theme']!, Icons.girl, themeProvider),
//                     _buildThemeOption('unisex', strings['unisex_theme']!, Icons.person, themeProvider),
//                   ],
//                 ),
                
//                 const SizedBox(height: 30),
                
//                 SizedBox(
//                   width: double.infinity,
//                   height: 50,
//                   child: ElevatedButton(
//                     onPressed: _isLoading ? null : _register,
//                     style: ElevatedButton.styleFrom(
//                       shape: RoundedRectangleBorder(
//                         borderRadius: BorderRadius.circular(10),
//                       ),
//                     ),
//                     child: _isLoading
//                         ? const CircularProgressIndicator(color: Colors.white)
//                         : Text(
//                             strings['register']!,
//                             style: const TextStyle(fontSize: 18),
//                           ),
//                   ),
//                 ),
                
//                 const SizedBox(height: 20),
                
//                 TextButton(
//                   onPressed: () {
//                     Navigator.pushReplacement(
//                       context,
//                       MaterialPageRoute(builder: (context) => const LoginScreen()),
//                     );
//                   },
//                   child: Text(
//                     strings['has_account']!,
//                     style: TextStyle(
//                       color: Theme.of(context).primaryColor,
//                       fontSize: 16,
//                     ),
//                   ),
//                 ),
//               ],
//             ),
//           ),
//         ),
//       ),
//     );
//   }
  
//   Widget _buildThemeOption(String theme, String title, IconData icon, ThemeProvider themeProvider) {
//     final isSelected = _selectedTheme == theme;
    
//     return GestureDetector(
//       onTap: () => setState(() => _selectedTheme = theme),
//       child: Container(
//         padding: const EdgeInsets.all(12),
//         decoration: BoxDecoration(
//           color: isSelected
//               ? Theme.of(context).primaryColor.withOpacity(0.2)
//               : Colors.grey[100],
//           borderRadius: BorderRadius.circular(12),
//           border: Border.all(
//             color: isSelected
//                 ? Theme.of(context).primaryColor
//                 : Colors.transparent,
//             width: 2,
//           ),
//         ),
//         child: Column(
//           children: [
//             Icon(
//               icon,
//               size: 40,
//               color: isSelected
//                   ? Theme.of(context).primaryColor
//                   : Colors.grey[600],
//             ),
//             const SizedBox(height: 8),
//             Text(
//               title,
//               style: TextStyle(
//                 fontSize: 12,
//                 fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
//               ),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
  
//   @override
//   void dispose() {
//     _usernameController.dispose();
//     _emailController.dispose();
//     _passwordController.dispose();
//     _confirmPasswordController.dispose();
//     super.dispose();
//   }
// }
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'login_screen.dart';
import '../providers/auth_provider.dart';
import '../providers/language_provider.dart';
import '../providers/theme_provider.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({Key? key}) : super(key: key);
  
  @override
  _RegisterScreenState createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _usernameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _confirmPasswordController = TextEditingController();
  String _selectedTheme = 'unisex';
  bool _isLoading = false;
  bool _obscurePassword = true;
  bool _obscureConfirmPassword = true;
  
  Future<void> _register() async {
    if (!_formKey.currentState!.validate()) return;
    if (_passwordController.text != _confirmPasswordController.text) {
      final language = Provider.of<LanguageProvider>(context, listen: false).strings;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(language['passwords_not_match']!),
          backgroundColor: Colors.red,
        ),
      );
      return;
    }
    
    setState(() => _isLoading = true);
    
    try {
      final authProvider = Provider.of<AuthProvider>(context, listen: false);
      await authProvider.register(
        _usernameController.text.trim(),
        _emailController.text.trim(),
        _passwordController.text.trim(),
        _selectedTheme,
      );
      
      final language = Provider.of<LanguageProvider>(context, listen: false).strings;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(language['registration_success']!),
          backgroundColor: Colors.green,
        ),
      );
      
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(builder: (context) => const LoginScreen()),
      );
    } catch (e) {
      final language = Provider.of<LanguageProvider>(context, listen: false).strings;
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          content: Text(language['register_error']!),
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
    final language = Provider.of<LanguageProvider>(context);
    final themeProvider = Provider.of<ThemeProvider>(context);
    final strings = language.strings;
    
    return Scaffold(
      appBar: AppBar(
        title: Text(strings['register_title']!),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.language),
            onPressed: _changeLanguage,
          ),
        ],
      ),
      body: LayoutBuilder(
        builder: (context, constraints) {
          return SingleChildScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            child: ConstrainedBox(
              constraints: BoxConstraints(
                minHeight: constraints.maxHeight,
              ),
              child: IntrinsicHeight(
                child: Padding(
                  padding: const EdgeInsets.all(20.0),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        // Лого или заголовок
                        Container(
                          margin: const EdgeInsets.only(bottom: 30),
                          child: Column(
                            children: [
                              Icon(
                                Icons.app_registration,
                                size: 60,
                                color: Theme.of(context).primaryColor,
                              ),
                              const SizedBox(height: 10),
                              Text(
                                strings['register_title']!,
                                style: TextStyle(
                                  fontSize: 22,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor,
                                ),
                              ),
                            ],
                          ),
                        ),
                        
                        Expanded(
                          child: Column(
                            children: [
                              TextFormField(
                                controller: _usernameController,
                                decoration: InputDecoration(
                                  labelText: strings['username'],
                                  hintText: strings['enter_username'],
                                  prefixIcon: const Icon(Icons.person),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return strings['enter_username'];
                                  }
                                  if (value.length < 3) {
                                    return strings['username_length'];
                                  }
                                  return null;
                                },
                              ),
                              
                              const SizedBox(height: 15),
                              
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
                              
                              const SizedBox(height: 15),
                              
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
                              
                              const SizedBox(height: 15),
                              
                              TextFormField(
                                controller: _confirmPasswordController,
                                obscureText: _obscureConfirmPassword,
                                decoration: InputDecoration(
                                  labelText: strings['confirm_password'],
                                  hintText: strings['enter_confirm_password'],
                                  prefixIcon: const Icon(Icons.lock_outline),
                                  suffixIcon: IconButton(
                                    icon: Icon(
                                      _obscureConfirmPassword ? Icons.visibility : Icons.visibility_off,
                                    ),
                                    onPressed: () {
                                      setState(() {
                                        _obscureConfirmPassword = !_obscureConfirmPassword;
                                      });
                                    },
                                  ),
                                  border: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(10),
                                  ),
                                ),
                                validator: (value) {
                                  if (value == null || value.isEmpty) {
                                    return strings['enter_confirm_password'];
                                  }
                                  return null;
                                },
                              ),
                              
                              const SizedBox(height: 25),
                              
                              Text(
                                strings['select_theme']!,
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: Theme.of(context).primaryColor,
                                ),
                                textAlign: TextAlign.center,
                              ),
                              
                              const SizedBox(height: 10),
                              
                              Row(
                                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                                children: [
                                  _buildThemeOption('boy', strings['boy_theme']!, Icons.boy, themeProvider),
                                  _buildThemeOption('girl', strings['girl_theme']!, Icons.girl, themeProvider),
                                  _buildThemeOption('unisex', strings['unisex_theme']!, Icons.person, themeProvider),
                                ],
                              ),
                              
                              const Spacer(),
                              
                              Container(
                                margin: const EdgeInsets.only(top: 20),
                                child: SizedBox(
                                  width: double.infinity,
                                  height: 50,
                                  child: ElevatedButton(
                                    onPressed: _isLoading ? null : _register,
                                    style: ElevatedButton.styleFrom(
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(10),
                                      ),
                                    ),
                                    child: _isLoading
                                        ? const CircularProgressIndicator(color: Colors.white)
                                        : Text(
                                            strings['register']!,
                                            style: const TextStyle(fontSize: 18),
                                          ),
                                  ),
                                ),
                              ),
                              
                              const SizedBox(height: 15),
                              
                              Center(
                                child: TextButton(
                                  onPressed: () {
                                    Navigator.pushReplacement(
                                      context,
                                      MaterialPageRoute(builder: (context) => const LoginScreen()),
                                    );
                                  },
                                  child: Text(
                                    strings['has_account']!,
                                    style: TextStyle(
                                      color: Theme.of(context).primaryColor,
                                      fontSize: 16,
                                    ),
                                  ),
                                ),
                              ),
                              
                              // Клавиатура ашылғанда бос орын
                              SizedBox(height: MediaQuery.of(context).viewInsets.bottom > 0 ? 50 : 0),
                            ],
                          ),
                        ),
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
  
  Widget _buildThemeOption(String theme, String title, IconData icon, ThemeProvider themeProvider) {
    final isSelected = _selectedTheme == theme;
    
    return GestureDetector(
      onTap: () => setState(() => _selectedTheme = theme),
      child: Container(
        width: 80,
        padding: const EdgeInsets.all(10),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).primaryColor.withOpacity(0.1)
              : Colors.grey[100],
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: isSelected
                ? Theme.of(context).primaryColor
                : Colors.transparent,
            width: 2,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(
              icon,
              size: 30,
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : Colors.grey[600],
            ),
            const SizedBox(height: 5),
            Text(
              title,
              style: TextStyle(
                fontSize: 10,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
              textAlign: TextAlign.center,
              maxLines: 2,
            ),
          ],
        ),
      ),
    );
  }
  
  @override
  void dispose() {
    _usernameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }
}