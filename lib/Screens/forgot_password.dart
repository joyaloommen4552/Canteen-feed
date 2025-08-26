import 'package:flutter/material.dart';
import 'package:lottie/lottie.dart';

class ForgotPassword extends StatelessWidget {
  const ForgotPassword({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Center(
        child: Container(
            child: Lottie.network(
                "https://lottie.host/f5f9c4c3-1e16-478e-919a-eac33c914277/SnYwCW3tfl.json")),
      ),
    );
  }
}
