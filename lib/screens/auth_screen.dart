import 'package:firebase_auth/firebase_auth.dart';
import 'package:material_ui/material_ui.dart';
import '../widgets/widgets.dart';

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
        body: SafeArea(
          child: Center(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(24),
              child: Form(
                key: key,
                child: Column(spacing: 14, children: [
                  ProductImage('images/logo.png', size: 200, radius: 20),
                  Text(register ? 'Buat akun baru' : 'Masuk untuk mulai belanja'),
                  const SizedBox(height: 8),
                  TextFormField(
                      controller: email,
                      keyboardType: TextInputType.emailAddress,
                      decoration: const InputDecoration(
                          labelText: 'Email', prefixIcon: Icon(Icons.email_outlined)),
                      validator: (v) => v!.contains('@') ? null : 'Email tidak valid'),
                  TextFormField(
                      controller: pass,
                      obscureText: true,
                      decoration: const InputDecoration(
                          labelText: 'Kata sandi', prefixIcon: Icon(Icons.lock_outline)),
                      validator: (v) => v!.length >= 6 ? null : 'Minimal 6 karakter'),
                  FilledButton(
                      onPressed: busy ? null : submit, child: Text(register ? 'Daftar' : 'Masuk')),
                  TextButton(
                      onPressed: () => setState(() => register = !register),
                      child: Text(register ? 'Sudah punya akun? Masuk' : 'Belum punya akun? Daftar')),
                ]),
              ),
            ),
          ),
        ),
      );
}
