import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../../constants/colors.dart';
import '../../constants/text_styles.dart';
import '../../constants/dimensions.dart';
import '../../providers/auth_provider.dart';

class LoginScreen extends StatefulWidget {
  const LoginScreen({super.key});

  @override
  State<LoginScreen> createState() => _LoginScreenState();
}

class _LoginScreenState extends State<LoginScreen> {
  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();
  final _passwordController = TextEditingController();
  bool _isLoading = false;

  @override
  void dispose() {
    _phoneController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  void _handleLogin() async {
    if (_formKey.currentState!.validate()) {
      setState(() => _isLoading = true);
      
      await Future.delayed(const Duration(seconds: 1)); // Simulación
      
      if (mounted) {
        context.read<AuthProvider>().login(
          _phoneController.text,
          _passwordController.text,
        );
        Navigator.pushReplacementNamed(context, '/home');
      }
    }
  }

  void _handleGoogleLogin() async {
    setState(() => _isLoading = true);
    
    await Future.delayed(const Duration(seconds: 1)); // Simulación
    
    if (mounted) {
      context.read<AuthProvider>().loginWithGoogle();
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  void _handleAppleLogin() async {
    setState(() => _isLoading = true);
    
    await Future.delayed(const Duration(seconds: 1)); // Simulación
    
    if (mounted) {
      context.read<AuthProvider>().loginWithApple();
      Navigator.pushReplacementNamed(context, '/home');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.backgroundWhite,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(AppDimensions.paddingXL),
          child: Form(
            key: _formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const SizedBox(height: AppDimensions.paddingXXL),
                
                // Logo
                Container(
                  width: 220,
                  height: 80,
                  margin: const EdgeInsets.only(bottom: AppDimensions.paddingXL),
                  decoration: BoxDecoration(
                    color: AppColors.backgroundGrayLight.withOpacity(0.15),
                    borderRadius: BorderRadius.circular(AppDimensions.radiusXL),
                  ),
                  child: const Center(
                    child: Text(
                      'Viva Market',
                      style: TextStyle(
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                        color: AppColors.primaryGreen,
                      ),
                    ),
                  ),
                ),
                
                // Título
                Text(
                  'Bienvenido de vuelta',
                  style: AppTextStyles.titleLarge,
                  textAlign: TextAlign.center,
                ),
                const SizedBox(height: AppDimensions.paddingS),
                Text(
                  'Inicia sesión para continuar',
                  style: AppTextStyles.bodyMedium.copyWith(
                    color: AppColors.textSecondary,
                  ),
                  textAlign: TextAlign.center,
                ),
                
                const SizedBox(height: AppDimensions.paddingXXXL),
                
                // Botones de autenticación social
                _buildSocialButton(
                  icon: LucideIcons.chrome,
                  text: 'Continuar con Google',
                  onPressed: _handleGoogleLogin,
                  isGoogle: true,
                ),
                const SizedBox(height: AppDimensions.paddingL),
                _buildSocialButton(
                  icon: LucideIcons.apple,
                  text: 'Continuar con Apple',
                  onPressed: _handleAppleLogin,
                  isGoogle: false,
                ),
                
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Separador
                Row(
                  children: [
                    const Expanded(child: Divider(color: AppColors.borderGray)),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: AppDimensions.paddingL),
                      child: Text(
                        'O',
                        style: AppTextStyles.bodyMedium.copyWith(
                          color: AppColors.textSecondary,
                        ),
                      ),
                    ),
                    const Expanded(child: Divider(color: AppColors.borderGray)),
                  ],
                ),
                
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Formulario tradicional
                _buildTextField(
                  controller: _phoneController,
                  label: 'Número de teléfono',
                  placeholder: 'Ej: 77123456',
                  keyboardType: TextInputType.phone,
                ),
                const SizedBox(height: AppDimensions.paddingL),
                _buildTextField(
                  controller: _passwordController,
                  label: 'Contraseña',
                  placeholder: 'Ingresa tu contraseña',
                  isPassword: true,
                ),
                
                const SizedBox(height: AppDimensions.paddingM),
                Align(
                  alignment: Alignment.centerRight,
                  child: TextButton(
                    onPressed: () {
                      // TODO: Implementar recuperación de contraseña
                    },
                    child: Text(
                      '¿Olvidaste tu contraseña?',
                      style: AppTextStyles.linkMedium,
                    ),
                  ),
                ),
                
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Botón de login
                ElevatedButton(
                  onPressed: _isLoading ? null : _handleLogin,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primaryGreen,
                    foregroundColor: AppColors.backgroundWhite,
                    padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingL),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
                    ),
                  ),
                  child: _isLoading
                      ? const SizedBox(
                          height: 20,
                          width: 20,
                          child: CircularProgressIndicator(
                            color: AppColors.backgroundWhite,
                            strokeWidth: 2,
                          ),
                        )
                      : Text(
                          'Iniciar Sesión',
                          style: AppTextStyles.buttonLarge,
                        ),
                ),
                
                const SizedBox(height: AppDimensions.paddingXL),
                
                // Footer
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                      '¿No tienes cuenta? ',
                      style: AppTextStyles.bodyMedium,
                    ),
                    TextButton(
                      onPressed: () => Navigator.pushNamed(context, '/signup'),
                      child: Text(
                        'Registrarse',
                        style: AppTextStyles.linkMedium.copyWith(
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSocialButton({
    required IconData icon,
    required String text,
    required VoidCallback onPressed,
    required bool isGoogle,
  }) {
    return OutlinedButton(
      onPressed: _isLoading ? null : onPressed,
      style: OutlinedButton.styleFrom(
        padding: const EdgeInsets.symmetric(vertical: AppDimensions.paddingL),
        side: const BorderSide(color: AppColors.borderGray, width: 2),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radiusFull),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(
            icon,
            color: isGoogle ? Colors.red : AppColors.textPrimary,
            size: AppDimensions.iconL,
          ),
          const SizedBox(width: AppDimensions.paddingM),
          Text(
            text,
            style: AppTextStyles.buttonMedium.copyWith(
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required String placeholder,
    TextInputType? keyboardType,
    bool isPassword = false,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          label,
          style: AppTextStyles.labelMedium,
        ),
        const SizedBox(height: AppDimensions.paddingS),
        TextFormField(
          controller: controller,
          keyboardType: keyboardType,
          obscureText: isPassword,
          decoration: InputDecoration(
            hintText: placeholder,
            hintStyle: AppTextStyles.bodyMedium.copyWith(
              color: AppColors.textSecondary,
            ),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: const BorderSide(color: AppColors.borderGray),
            ),
            focusedBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(AppDimensions.radiusM),
              borderSide: const BorderSide(color: AppColors.primaryGreen, width: 2),
            ),
            contentPadding: const EdgeInsets.all(AppDimensions.paddingL),
          ),
          validator: (value) {
            if (value == null || value.isEmpty) {
              return 'Este campo es obligatorio';
            }
            return null;
          },
        ),
      ],
    );
  }
}
