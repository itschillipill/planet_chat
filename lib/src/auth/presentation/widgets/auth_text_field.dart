import 'package:flutter/material.dart';

class AuthField extends StatefulWidget {
  final String hintText;
  final TextEditingController controller;
  final bool isObscurableText;
  const AuthField({
    super.key,
    required this.hintText,
    required this.controller,
    this.isObscurableText = false,
  });

  @override
  State<AuthField> createState() => _AuthFieldState();
}

class _AuthFieldState extends State<AuthField> {
  bool isObscureText = false;
  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4.0),
      child: TextFormField(
        controller: widget.controller,
        decoration: InputDecoration(
          hintText: widget.hintText,
          prefixIcon:
              widget.isObscurableText
                  ? IconButton(
                    onPressed: () {
                      setState(() {
                        isObscureText = !isObscureText;
                        FocusScope.of(context).unfocus();
                      });
                    },
                    icon: Icon(
                      isObscureText ? Icons.visibility : Icons.visibility_off,
                    ),
                  )
                  : null,
        ),
        validator: (value) {
          if (value!.isEmpty) {
            return "${widget.hintText} is missing!";
          }
          return null;
        },
        obscureText: isObscureText,
      ),
    );
  }
}
