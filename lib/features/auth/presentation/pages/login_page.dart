import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_bot/core/theme/app_colors.dart';
import 'package:gym_bot/features/auth/presentation/pages/register_page.dart';
import '../../../../core/routes/app_route.dart';
import '../bloc/auth_bloc.dart';

class LoginPage extends StatefulWidget {
  const LoginPage({super.key});

  @override
  State<LoginPage> createState() => _LoginPageState();
}

class _LoginPageState extends State<LoginPage> {
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // 1. World-Class Background Image (Generated asset)
          Image.asset(
            'assets/images/pro_bg.png',
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),
          BlocConsumer<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is AuthFailure) {
                ScaffoldMessenger.of(
                  context,
                ).showSnackBar(SnackBar(content: Text(state.message)));
              }
            },
            builder: (context, state) {
              return Container(
                // decoration: const BoxDecoration(
                //   gradient: LinearGradient(
                //     colors: [Color(0xFFB1EAE8), Color(0xFFEFFBFA)],
                //     begin: Alignment.topLeft,
                //     end: Alignment.bottomRight,
                //   ),
                // ),
                child: SafeArea(
                  child: Center(
                    child: SingleChildScrollView(
                      padding: const EdgeInsets.all(30.0),
                      child: Column(
                        children: [
                          // Logo Section
                          const Icon(
                            Icons.fitness_center_rounded,
                            size: 100,
                            color: Color(0xFF2D3E3D),
                          ),
                          const SizedBox(height: 10),
                          Text(
                            "GYMBOT PRO",
                            style: TextStyle(
                              fontSize: 32,
                              fontWeight: FontWeight.bold,
                              letterSpacing: 2,
                            ),
                          ),
                          const Text(
                            "Fuel your transformation",
                            style: TextStyle(color: Colors.black54),
                          ),
                          const SizedBox(height: 60),

                          // Input Fields
                          _buildTextField(
                            _emailController,
                            "Email Address",
                            Icons.email_outlined,
                          ),
                          const SizedBox(height: 20),
                          _buildTextField(
                            _passwordController,
                            "Password",
                            Icons.lock_outline,
                            isPassword: true,
                          ),

                          const SizedBox(height: 40),

                          // Action Button
                          SizedBox(
                            width: double.infinity,
                            height: 60,
                            child: ElevatedButton(
                              style: ElevatedButton.styleFrom(
                                backgroundColor: GymBotColors.primary,
                                shape: RoundedRectangleBorder(
                                  borderRadius: BorderRadius.circular(40),
                                ),
                                elevation: 5,
                              ),
                              // onPressed: state is AuthLoading
                              //     ? null
                              //     : () {
                              //         context.read<AuthBloc>().add(
                              //           LoginSubmitted(
                              //             _emailController.text,
                              //             _passwordController.text,
                              //           ),
                              //         );
                              //       },
                              onPressed: ()=> context.go(AppRouter.home),
                              child: state is AuthLoading
                                  ? const CircularProgressIndicator()
                                  : const Text(
                                      "LOGIN",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                            ),
                          ),

                          TextButton(
                            onPressed: () => context.push(AppRouter.register),
                            child: const Text(
                              "New here? Create Account",
                              style: TextStyle(color: Colors.black87),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget _buildTextField(
    TextEditingController controller,
    String label,
    IconData icon, {
    bool isPassword = false,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.5),
        borderRadius: BorderRadius.circular(20),
      ),
      child: TextField(
        controller: controller,
        obscureText: isPassword,
        decoration: InputDecoration(
          prefixIcon: Icon(icon),
          labelText: label,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(
            horizontal: 20,
            vertical: 15,
          ),
        ),
      ),
    );
  }
}
