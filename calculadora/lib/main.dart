import 'package:flutter/material.dart';
import 'dart:math';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Mi Primera App'),
          backgroundColor: Colors.indigo,
        ),
        body: const PaginaPrincipal(),
      ),
    );
  }
}

class PaginaPrincipal extends StatelessWidget {
  const PaginaPrincipal({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Container(
            padding: const EdgeInsets.all(20.0),
            margin: const EdgeInsets.symmetric(horizontal: 20.0),
            decoration: BoxDecoration(
              color: Colors.grey[200],
              borderRadius: BorderRadius.circular(10.0),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: <Widget>[
                Icon(Icons.favorite, color: Colors.red, size: 30.0),
                SizedBox(width: 10),
                Text(
                  '¡Hola, Flutter!',
                  style: TextStyle(fontSize: 28.0, color: Colors.indigo),
                ),
              ],
            ),
          ),
          const SizedBox(height: 20),
          ElevatedButton(
            onPressed: () {
              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => const SegundaPantalla(),
                ),
              );
              const snackBar = SnackBar(
                content: Text('¡Bienvenido a la segunda pagina! 🎉'),
                duration: Duration(seconds: 6),
                backgroundColor: Colors.indigo,
              );
              ScaffoldMessenger.of(context).showSnackBar(snackBar);
            },
            child: const Text('Presióname'),
          ),
        ],
      ),
    );
  }
}

class SegundaPantalla extends StatefulWidget {
  const SegundaPantalla({super.key});

  @override
  State<SegundaPantalla> createState() => _SegundaPantallaState();
}

class _SegundaPantallaState extends State<SegundaPantalla> {
  final TextEditingController _controller1 = TextEditingController();
  final TextEditingController _controller2 = TextEditingController();
  String _operacionRealizada = '';
  String _resultadoPrincipal = '';
  String _resultadoAdicional = '';

  void _mostrarError(String mensaje) {
    setState(() {
      _operacionRealizada = '';
      _resultadoPrincipal = '';
      _resultadoAdicional = '';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(mensaje), backgroundColor: Colors.red),
    );
  }

  bool _validarCampos() {
    if (_controller1.text.isEmpty || _controller2.text.isEmpty) {
      _mostrarError('Ambos campos deben estar completos.');
      return false;
    }
    final num1 = double.tryParse(_controller1.text);
    final num2 = double.tryParse(_controller2.text);
    if (num1 == null || num2 == null) {
      _mostrarError('Por favor ingresa números válidos.');
      return false;
    }
    return true;
  }

  void _sumar() {
    if (!_validarCampos()) return;
    final num1 = double.parse(_controller1.text);
    final num2 = double.parse(_controller2.text);
    setState(() {
      _operacionRealizada = 'Suma';
      _resultadoPrincipal = '${num1 + num2}';
      _resultadoAdicional = '';
    });
  }

  void _restar() {
    if (!_validarCampos()) return;
    final num1 = double.parse(_controller1.text);
    final num2 = double.parse(_controller2.text);
    setState(() {
      _operacionRealizada = 'Resta';
      _resultadoPrincipal = '${num1 - num2}';
      _resultadoAdicional = '';
    });
  }

  void _multiplicar() {
    if (!_validarCampos()) return;
    final num1 = double.parse(_controller1.text);
    final num2 = double.parse(_controller2.text);
    setState(() {
      _operacionRealizada = 'Multiplicación';
      _resultadoPrincipal = '${num1 * num2}';
      _resultadoAdicional = '';
    });
  }

  void _dividir() {
    if (!_validarCampos()) return;
    final int? num1 = int.tryParse(_controller1.text);
    final int? num2 = int.tryParse(_controller2.text);
    if (num1 == null || num2 == null) {
      _mostrarError('La división solo admite números enteros.');
      return;
    }
    if (num2 == 0) {
      _mostrarError('No se puede dividir por cero.');
      return;
    }
    setState(() {
      _operacionRealizada = 'División';
      _resultadoPrincipal = 'Cociente: ${num1 ~/ num2}';
      _resultadoAdicional = 'Residuo: ${num1 % num2}';
    });
  }

  void _potenciar() {
    if (!_validarCampos()) return;
    final num1 = double.parse(_controller1.text);
    final num2 = double.parse(_controller2.text);
    setState(() {
      _operacionRealizada = 'Potenciación';
      _resultadoPrincipal =
          '${num1.toString()} ^ ${num2.toString()} = ${pow(num1, num2)}';
      _resultadoAdicional = '';
    });
  }

  void _radicar() {
    if (!_validarCampos()) return;
    final num1 = double.parse(_controller1.text);
    final num2 = double.parse(_controller2.text);
    if (num2 == 0) {
      _mostrarError('El índice de la raíz no puede ser cero.');
      return;
    }
    setState(() {
      _operacionRealizada = 'Radicación';
      _resultadoPrincipal =
          'Raíz $num2-ésima de $num1 = ${num1 >= 0 ? pow(num1, 1 / num2) : 'No definida para negativos'}';
      _resultadoAdicional = '';
    });
  }

  void _logaritmo() {
    if (!_validarCampos()) return;
    final num1 = double.parse(_controller1.text);
    final num2 = double.parse(_controller2.text);
    if (num1 <= 0 || num2 <= 0 || num2 == 1) {
      _mostrarError(
        'Para logaritmos, ambos números deben ser positivos y la base distinta de 1.',
      );
      return;
    }
    setState(() {
      _operacionRealizada = 'Logaritmación';
      _resultadoPrincipal =
          'log_$num2($num1) = ${(log(num1) / log(num2)).toStringAsPrecision(6)}';
      _resultadoAdicional = '';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Segunda Pantalla'),
        backgroundColor: Colors.indigo,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Text(
              'Desarrollado por William Arias',
              style: TextStyle(
                fontSize: 16,
                color: Colors.indigo,
                fontWeight: FontWeight.bold,
                letterSpacing: 1.2,
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller1,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número 1',
                border: OutlineInputBorder(),
                hintText: 'Ingrese el primer número',
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: _controller2,
              keyboardType: TextInputType.number,
              decoration: const InputDecoration(
                labelText: 'Número 2',
                border: OutlineInputBorder(),
                hintText: 'Ingrese el segundo número',
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                ElevatedButton(onPressed: _sumar, child: const Text('Sumar')),
                ElevatedButton(onPressed: _restar, child: const Text('Restar')),
                ElevatedButton(
                  onPressed: _multiplicar,
                  child: const Text('Multiplicar'),
                ),
                ElevatedButton(
                  onPressed: _dividir,
                  child: const Text('Dividir'),
                ),
                ElevatedButton(
                  onPressed: _potenciar,
                  child: const Text('Potenciación'),
                ),
                ElevatedButton(
                  onPressed: _radicar,
                  child: const Text('Radicación'),
                ),
                ElevatedButton(
                  onPressed: _logaritmo,
                  child: const Text('Logaritmación'),
                ),
              ],
            ),
            const SizedBox(height: 24),
            if (_operacionRealizada.isNotEmpty)
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Operación: $_operacionRealizada',
                    style: const TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Text(
                    'Resultado: $_resultadoPrincipal',
                    style: const TextStyle(fontSize: 20, color: Colors.indigo),
                  ),
                  if (_resultadoAdicional.isNotEmpty)
                    Text(
                      _resultadoAdicional,
                      style: const TextStyle(
                        fontSize: 16,
                        color: Colors.indigo,
                      ),
                    ),
                ],
              ),
            const SizedBox(height: 32),
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: const Text('Volver atrás'),
            ),
          ],
        ),
      ),
    );
  }
}
