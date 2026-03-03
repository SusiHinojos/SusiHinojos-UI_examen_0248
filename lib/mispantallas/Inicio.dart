import 'package:flutter/material.dart';

class Inicio extends StatelessWidget {
  const Inicio({super.key});
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      // Fondo más claro para limpieza visual
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          "Jardin de las maravillas",
          style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Icon(Icons.shopping_bag_outlined, color: Colors.purple), // 1. Bolsa
          SizedBox(width: 15),
          Icon(Icons.person_outline, color: Colors.purple), // 2. Usuario
          SizedBox(width: 15),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Lidia Hinojos - Grupo 6J",
              style: TextStyle(fontWeight: FontWeight.bold, color: Colors.purple),
            ),
            const SizedBox(height: 15),
            const Text(
              "Descubre nuestras\natracciones",
              style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 25),
            const Text(
              "Categorías",
              style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),
            
            // --- CATEGORÍAS EN CUADRADO ---
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                _categoriaCuadrada(Icons.toys, "Basicos"),
                _categoriaCuadrada(Icons.flash_on, "VIP"),
                _categoriaCuadrada(Icons.fastfood, "Comida"),
                _categoriaCuadrada(Icons.confirmation_number, "Boletos"),
              ],
            ),
            
const SizedBox(height: 35),

            // --- SECCIÓN AGREGADOS + BOTÓN VER TODO ---
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  "Agregadas recientemente",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                TextButton(
                  onPressed: () {
                    Navigator.pushNamed(context, '/pantalla2');
                  },
                  child: const Text(
                    "Ver todo",
                    style: TextStyle(
                      color: Colors.purple, 
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ],
            ),
            
            const SizedBox(height: 10),

            // --- GRID DE 4 IMÁGENES ---
            GridView.count(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              crossAxisCount: 2,
              crossAxisSpacing: 15,
              mainAxisSpacing: 15,
              children: [
                _tarjetaImagen("https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/atraccion.jpeg"),
                _tarjetaImagen("https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/barco.jpg"),
                _tarjetaImagen("https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/carrusel.jpg"),
                _tarjetaImagen("https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/rueda.jpg"),
              ],
            ),
          ],
        ),
      ),
    );
  }

  // Widget para categorías CUADRADAS
  Widget _categoriaCuadrada(IconData icon, String label) {
    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: Colors.purple[50],
            borderRadius: BorderRadius.circular(12),
          ),
          child: Icon(icon, color: Colors.purple[700], size: 28),
        ),
        const SizedBox(height: 8),
        Text(label, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.w500)),
      ],
    );
  }

  // Widget para las tarjetas de imagen
  Widget _tarjetaImagen(String url) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(15),
        color: Colors.purple[50],
      ),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(15),
        child: Image.network(
          url,
          fit: BoxFit.cover,
          errorBuilder: (context, error, stackTrace) => 
              const Icon(Icons.broken_image, color: Colors.purple),
        ),
      ),
    );
  }
}