import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

void main() {
  runApp(const MiAplicacion());
}

class MiAplicacion extends StatelessWidget {
  const MiAplicacion({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'CounterApp',
      home: const PantallaContador(),
    );
  }
}

class PantallaContador extends StatefulWidget {
  const PantallaContador({super.key});

  @override
  State<PantallaContador> createState() => _PantallaContadorState();
}

class _PantallaContadorState extends State<PantallaContador> {
  int contador = 0;

  void sumar() {
    setState(() {
      contador++;
    });
  }

  void restar() {
    if (contador > 0) {
      setState(() {
        contador--;
      });
    }
  }

  void reiniciar() {
    setState(() {
      contador = 0;
    });
  }

  void salir() {
    SystemNavigator.pop();
  }

  String textoClick() {
    if (contador == 0 || contador == 1) {
      return 'Click';
    } else {
      return 'Clicks';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: const Icon(Icons.menu),
        title: const Text('CounterApp'),
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Número de clicks',
              style: TextStyle(
                fontSize: 28,
              ),
            ),
            Text(
              '$contador ${textoClick()}',
              style: const TextStyle(
                fontSize: 30,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: Column(
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          _CustomButton(
            icono: Icons.add,
            funcion: sumar,
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icono: Icons.remove,
            funcion: restar,
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icono: Icons.refresh,
            funcion: reiniciar,
          ),
          const SizedBox(height: 10),
          _CustomButton(
            icono: Icons.exit_to_app,
            funcion: salir,
          ),
        ],
      ),
    );
  }
}

class _CustomButton extends StatelessWidget {
  final IconData icono;
  final VoidCallback funcion;

  const _CustomButton({
    required this.icono,
    required this.funcion,
  });

  @override
  Widget build(BuildContext context) {
    return FloatingActionButton(
      onPressed: funcion,
      child: Icon(icono),
    );
  }
}