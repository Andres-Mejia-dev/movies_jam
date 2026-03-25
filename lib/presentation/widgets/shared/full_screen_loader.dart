//* -------------------- Implementar un loader full screen ------------------- */

import 'package:flutter/material.dart';

// Implementar un loader full screen
class FullScreenLoader extends StatelessWidget {
  const FullScreenLoader({super.key});

  // Stream de mensajes de carga
  Stream<String> getLoadingMessages() {
    final messages = <String>[
      'Cargando Películas',
      'Espere un momento...',
      'Comprando Palomitas...',
      'Cargando populares...',
      'Getting things ready...',
    ];
    return Stream.periodic(const Duration(seconds: 2), (step) {
      return messages[step];
    }).take(messages.length);
  }

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text('Loading...'),
          const SizedBox(height: 20),
          const CircularProgressIndicator(strokeWidth: 2.0),
          const SizedBox(height: 20),

          // Text que se actualiza con el stream
          StreamBuilder(
            stream: getLoadingMessages(),
            builder: (context, snapshot) {
              if (!snapshot.hasData) return const Text('Cargando...');
              return Text(snapshot.data!);
            },
          ),
        ],
      ),
    );
  }
}
