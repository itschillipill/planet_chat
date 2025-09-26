import 'package:flutter/material.dart';
import 'package:planet_chat/src/auth/controller/auth_controller.dart';
import 'package:planet_chat/src/auth/presentation/widgets/auth_text_field.dart';

class AuthGate extends StatelessWidget {
  final VoidCallback onSignIn;
  final VoidCallback onSignUp;
  AuthGate({super.key, required this.onSignIn, required this.onSignUp});

  final TextEditingController nameController = TextEditingController();

  final TextEditingController emailController = TextEditingController();

  final TextEditingController passwordController = TextEditingController();

  final AuthGateController _controller = AuthGateController();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: GestureDetector(
          onTap: () => FocusScope.of(context).unfocus(),
          child: Center(
            child: ConstrainedBox(
              constraints: const BoxConstraints(maxWidth: 700),
              child: AnimatedBuilder(
                animation: Listenable.merge([_controller]),
                builder: (context, state) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      children: [
                        Expanded(
                          child: Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            children: [
                              AnimatedCrossFade(
                                crossFadeState:
                                    _controller.isSignIn
                                        ? CrossFadeState.showFirst
                                        : CrossFadeState.showSecond,
                                duration: _controller.kAnimationDuriation,
                                firstChild: const Text(
                                  "Sign In",
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                secondChild: const Text(
                                  "Sign Up",
                                  style: TextStyle(
                                    fontSize: 28,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ),
                              const SizedBox(height: 24),
                              AuthField(
                                hintText: "Email",
                                controller: emailController,
                              ),
                              AnimatedSwitcher(
                                duration: _controller.kAnimationDuriation,
                                transitionBuilder: (child, animation) {
                                  final offsetAnimation = Tween<Offset>(
                                    begin:
                                        _controller.isSignIn
                                            ? const Offset(1, 0)
                                            : const Offset(-1, 0),
                                    end: Offset.zero,
                                  ).animate(animation);
          
                                  return SlideTransition(
                                    position: offsetAnimation,
                                    child: child,
                                  );
                                },
                                child:
                                    _controller.isSignIn
                                        ? SizedBox(
                                          key: const ValueKey("name"),
                                          child: AuthField(
                                            hintText: "Name",
                                            controller: nameController,
                                          ),
                                        )
                                        : const SizedBox.shrink(
                                          key: ValueKey("empty"),
                                        ),
                              ),
          
                              AuthField(
                                hintText: "Password",
                                controller: passwordController,
                                isObscurableText: true,
                              ),
          
                              const SizedBox(height: 24),
          
                              ElevatedButton(
                                onPressed: () {
                                  if (_controller.isSignIn) {
                                    onSignIn();
                                  } else {
                                    onSignUp();
                                  }
                                },
                                child: AnimatedCrossFade(
                                  firstChild: const Text("Sign In"),
                                  secondChild: const Text("Sign Up"),
                                  crossFadeState:
                                      _controller.isSignIn
                                          ? CrossFadeState.showFirst
                                          : CrossFadeState.showSecond,
                                  duration: _controller.kAnimationDuriation,
                                  firstCurve: Curves.bounceIn,
                                  secondCurve: Curves.bounceOut,
                                ),
                              ),
          
                              const SizedBox(height: 16),
          
                              AnimatedSwitcher(
                                duration: _controller.kAnimationDuriation,
                                switchInCurve: Curves.bounceIn,
                                switchOutCurve: Curves.bounceOut,
                                child:
                                    _controller.isSignIn
                                        ? TextButton(
                                          onPressed: () {
                                            _controller.toggleAuthMode();
                                          },
                                          child: const Text(
                                            "Don’t have an account? Sign Up",
                                          ),
                                        )
                                        : TextButton(
                                          onPressed: () {
                                            _controller.toggleAuthMode();
                                          },
                                          child: const Text(
                                            "Already have an account? Sign In",
                                          ),
                                        ),
                              ),
                            ],
                          ),
                        ),
          
                        Padding(
                          padding: const EdgeInsets.all(8.0),
                          child: TextButton(
                            onPressed: () {},
                            child: Text("Need Help?"),
                          ),
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
          ),
        ),
      ),
    );
  }
}
