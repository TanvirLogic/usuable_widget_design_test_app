import 'package:flutter/material.dart';

class MyTextFormFields {
  static Widget myTextFormFields1() {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        // Default Material Look
        labelText: 'Enter Email Address',
        hintText: 'user@example.com',
        prefixIcon: const Icon(Icons.email_outlined),

        // Custom Underline (optional, but shows full control)
        enabledBorder: UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.grey.shade400),
        ),
        focusedBorder: const UnderlineInputBorder(
          borderSide: BorderSide(color: Colors.blue, width: 2.0),
        ),
      ),
      validator: (value) => value!.isEmpty ? 'Required' : null,
    );
  }

  static Widget myTextFormFields2() {
    return TextFormField(
      keyboardType: TextInputType.emailAddress,
      decoration: InputDecoration(
        labelText: 'Email Address',
        hintText: 'user@example.com',
        prefixIcon: const Icon(Icons.email_outlined),

        // Key to the Outlined Design
        border: const OutlineInputBorder(
          borderRadius: BorderRadius.all(
            Radius.circular(10.0),
          ), // Rounded corners
          borderSide: BorderSide(color: Colors.grey),
        ),
        // Optional: Customize on focus
        focusedBorder: OutlineInputBorder(
          borderRadius: const BorderRadius.all(Radius.circular(10.0)),
          borderSide: BorderSide(color: Colors.blue, width: 2.0),
        ),
      ),
      validator: (value) => value!.isEmpty ? 'Required' : null,
    );
  }

  static Widget myTextFormFields3() {
    return TextFormField(
      keyboardType: TextInputType.visiblePassword,
      obscureText: true,
      decoration: InputDecoration(
        labelText: 'Password',
        hintText: 'Enter your password',
        prefixIcon: const Icon(Icons.lock_outline),

        // Key to the Filled Design
        filled: true,
        fillColor: Colors.grey.shade100, // Light grey background
        // Use OutlineInputBorder but hide its color or set a small radius
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: BorderSide.none, // Hides the default gray border
        ),

        // Ensures the label floats *above* the filled area
        floatingLabelBehavior: FloatingLabelBehavior.auto,

        // Optional: Customize border on focus
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(12.0),
          borderSide: const BorderSide(color: Colors.blue, width: 2.0),
        ),
      ),
      validator: (value) => value!.isEmpty ? 'Required' : null,
    );
  }

  static Widget myTextFormFields4() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8.0),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 3,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: TextFormField(
        keyboardType: TextInputType.emailAddress,
        decoration: const InputDecoration(
          labelText: 'Email Address',
          hintText: 'user@example.com',
          prefixIcon: Icon(Icons.email_outlined),
          // Key to the Borderless Design
          border: InputBorder
              .none, // Removes ALL borders (default, enabled, focused)
          contentPadding: EdgeInsets.symmetric(vertical: 15.0),
        ),
        validator: (value) => value!.isEmpty ? 'Required' : null,
      ),
    );
  }
}
