import 'package:flutter/material.dart';

void main() {
  runApp(const MiAplicacion());
}

//WIDGET PRINCIPAL DE LA APP
class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter de prueba',
      theme: ThemeData(
        colorScheme: ColorScheme.fromSeed(seedColor: Colors.indigo),
      ),
      home: const VentanaInicio(),
    );
  }
}

//WIDGET PRINCIPAL DE LA PANTALLA
class VentanaInicio extends StatefulWidget {
  const VentanaInicio({super.key});

  @override
  State<VentanaInicio> createState() => _VentanaInicioEstado();
}

//ESTADO DE LA PANTALLA
class _VentanaInicioEstado extends State<VentanaInicio> {
  String _texto = "";   // Texto mostrado
  bool _activo = false;// Indica si el conteo está en curso

  //FUNCIÓN PARA INICIAR EL CONTEO
  Future<void> _arrancarConteo() async {
    if (_activo) return;   // Evita duplicados

    setState(() {
      _activo = true;
      _texto = "Esperando 5 segundos...";
    });

    // Espera inicial
    await Future.delayed(const Duration(seconds: 5));

    // Cuenta regresiva de 10 a 0
    for (int i = 10; i >= 0; i--) {
      if (!mounted) return;
      setState(() {
        _texto = "$i";
      });

      if (i > 0) {
        await Future.delayed(const Duration(seconds: 1));
      }
    }

    // Termina el conteo
    if (!mounted) return;
    setState(() {
      _texto = "¡Terminado!";
      _activo = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Pantalla Principal"),
      ),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              _texto,
              style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 30),
            ElevatedButton(
              onPressed: _activo ? null : _arrancarConteo,
              child: const Text("Iniciar Contador"),
            ),
          ],
        ),
      ),
    );
  }
}
