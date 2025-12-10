import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';


class CustomTextfield extends StatefulWidget {
  const CustomTextfield({
    super.key,
    required this.hint,
    required this.ispawsword,
    required this.controller,
  });
  final String hint;
  final bool ispawsword;
  final TextEditingController controller;

  @override
  State<CustomTextfield> createState() => _CustomTextfieldState();
}

class _CustomTextfieldState extends State<CustomTextfield> {
  late bool _obscureText;
  @override
  void initState() {
    super.initState();
    _obscureText = widget.ispawsword;
  }

  void _togglepassword() {
    setState(() {
      _obscureText = !_obscureText;
    });
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: widget.controller,
      cursorHeight: 20,
      cursorColor: Colors.white,
      validator: (v) {
        if (v == null || v.isEmpty) {
          return "Field is required ${widget.hint}";
        }
        return null;
      },
      obscureText: _obscureText,
      style: TextStyle(color: Colors.white),
      decoration: InputDecoration(
        suffixIcon: widget.ispawsword
            ? GestureDetector(
                onTap: () => _togglepassword(),
                child: Icon(
                  _obscureText ? CupertinoIcons.eye_slash : CupertinoIcons.eye,color: Colors.white,
                ),
              )
            : null,
        hintText: widget.hint,
        hintStyle: TextStyle(color: Colors.white),
        fillColor: Colors.transparent,
        filled: true,
        enabledBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        errorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderSide: BorderSide(color: Colors.white),
        ),
      ),
    );
  }
}
