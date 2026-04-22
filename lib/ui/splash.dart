import 'package:flutter/material.dart';
import 'home.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen>
    with TickerProviderStateMixin {
  late AnimationController _controller;

  String nome = '';
  int idade = 0;

  double _anim = 0.0;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..addListener(() {
      setState(() {
        _anim = _controller.value;
      });
    });

    _controller.forward();
  }

  void irParaHome() {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => Home(nome: nome, idade: idade)),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Transform.translate(
              offset: Offset(0, -300 + (300 * _anim)),
              child: Image.asset('assets/avatar.png', width: 300, height: 300),
            ),

            SizedBox(height: 20),

            ElevatedButton(onPressed: irParaHome, child: Text("Entrar")),

            Padding(
              padding: const EdgeInsets.all(18.0),
              child: TextField(
                decoration: InputDecoration(labelText: "Digite seu nome"),
                onChanged: (value) {
                  nome = value;
                },
              ),
            ),

            Padding(
              padding: const EdgeInsets.all(18.0),
              child: TextField(
                decoration: InputDecoration(labelText: "Digite sua idade"),
                keyboardType: TextInputType.number,
                onChanged: (value) {
                  idade = int.tryParse(value) ?? 0;
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
