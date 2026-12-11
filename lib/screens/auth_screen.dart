import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';

class AuthScreen extends StatefulWidget {
  const AuthScreen({super.key});
  @override
  State<AuthScreen> createState() => _AuthScreenState();
}

class _AuthScreenState extends State<AuthScreen> {
  final key = GlobalKey<FormState>();
  final email = TextEditingController(), pass = TextEditingController();
  bool register = false, busy = false;

  @override
  void dispose() {
    email.dispose();
    pass.dispose();
    super.dispose();
  }

  Future<void> submit() async {
    if (!key.currentState!.validate()) return;
    FocusScope.of(context).unfocus();
    setState(() => busy = true);
    try {
      final auth = FirebaseAuth.instance;
      register
          ? await auth.createUserWithEmailAndPassword(email: email.text.trim(), password: pass.text)
          : await auth.signInWithEmailAndPassword(email: email.text.trim(), password: pass.text);
    } on FirebaseAuthException catch (e) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(e.message ?? e.code)));
      }
    }
    if (mounted) setState(() => busy = false);
  }

  @override
  Widget build(BuildContext context) => Scaffold(
        appBar: AppBar(title: Text(register ? 'Daftar akun' : 'Masuk ke Thrift Aulia')),
        body: Form(
          key: key,
          child: ListView(padding: const EdgeInsets.all(24), children: [
            TextFormField(
                controller: email,
                keyboardType: TextInputType.emailAddress,
                decoration: const InputDecoration(labelText: 'Email'),
                validator: (v) => v!.contains('@') ? null : 'Email tidak valid'),
            TextFormField(
                controller: pass,
                obscureText: true,
                decoration: const InputDecoration(labelText: 'Kata sandi'),
                validator: (v) => v!.length >= 6 ? null : 'Minimal 6 karakter'),
            const SizedBox(height: 24),
            FilledButton(
                onPressed: busy ? null : submit,
                child: Text(register ? 'Daftar' : 'Masuk')),
            TextButton(
                onPressed: () => setState(() => register = !register),
                child: Text(register ? 'Sudah punya akun? Masuk' : 'Belum punya akun? Daftar')),
          ]),
        ),
      );
}
