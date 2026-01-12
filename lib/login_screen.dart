import 'package:flutter/material.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // REQUISITO: Color de fondo #E62F16 (hexadecimal 0xFF + E62F16)
      backgroundColor: const Color(0xFFE62F16),

      body: SafeArea(
        child: Center(
          child: SingleChildScrollView(
            // SingleChildScrollView evita errores si la pantalla es muy pequeña
            child: Padding(
              // REQUISITO: Padding (Margen general de 20 píxeles)
              padding: const EdgeInsets.all(20.0),
              child: Column(
                // REQUISITO: Column (Elementos uno debajo de otro)
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  // REQUISITO: Image
                  // Asegúrate de que 'assets/logo.png' existe y está en pubspec.yaml
                  Image.asset(
                    'assets/path_logo.png',
                    height: 150, // Ajusta esto según el tamaño de tu logo
                    // Esto evita que la app explote si no encuentra la imagen:
                    errorBuilder: (context, error, stackTrace) {
                      return const Icon(
                        Icons.image_not_supported,
                        size: 100,
                        color: Colors.white,
                      );
                    },
                  ),

                  const SizedBox(height: 40), // Espaciador vertical
                  // --- INPUT EMAIL ---
                  TextField(
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: 'Email',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(
                          10,
                        ), // Bordes redondeados
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // --- INPUT PASSWORD ---
                  TextField(
                    obscureText: true, // Ocultar texto para contraseñas
                    decoration: InputDecoration(
                      filled: true,
                      fillColor: Colors.white,
                      hintText: 'Password',
                      contentPadding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 15,
                      ),
                      border: OutlineInputBorder(
                        borderRadius: BorderRadius.circular(10),
                        borderSide: BorderSide.none,
                      ),
                    ),
                  ),

                  const SizedBox(height: 40),

                  // REQUISITO: Buttons
                  // Usamos SizedBox para darle ancho infinito (width: double.infinity)
                  SizedBox(
                    width: double.infinity,
                    height: 50,
                    child: ElevatedButton(
                      onPressed: () {
                        // Acción al pulsar botón
                        print("Login pulsado");
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.white, // Fondo botón
                        foregroundColor: const Color(
                          0xFFE62F16,
                        ), // Texto botón (Rojo)
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text(
                        'LOG IN',
                        style: TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 16,
                        ),
                      ),
                    ),
                  ),

                  const SizedBox(height: 20),

                  // REQUISITO: Row
                  // Usamos Row para centrar el texto horizontalmente (aunque en este caso Text solo bastaría, cumple el requisito)
                  const Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        "¿Olvidaste tu contraseña?",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ],
                  ),

                  const SizedBox(height: 40),

                  // REQUISITO: RichText
                  // Permite mezclar estilos (negrita, subrayado) en un mismo párrafo
                  RichText(
                    textAlign: TextAlign.center,
                    text: const TextSpan(
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 12,
                      ), // Estilo base
                      children: [
                        TextSpan(text: "Al continuar, aceptas nuestros "),
                        TextSpan(
                          text: "Terms of use",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: " y "),
                        TextSpan(
                          text: "Privacy Policy",
                          style: TextStyle(
                            fontWeight: FontWeight.bold,
                            decoration: TextDecoration.underline,
                          ),
                        ),
                        TextSpan(text: "."),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
