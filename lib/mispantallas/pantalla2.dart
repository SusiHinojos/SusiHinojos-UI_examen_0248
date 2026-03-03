import 'package:flutter/material.dart';

class Pantalla2 extends StatelessWidget {
  const Pantalla2({super.key});

  @override
  Widget build(BuildContext context) {
    // ESTA ES LA LISTA COMPLETA. 
    // Solo cambia lo que está entre comillas en "img" por tu link de GitHub.
    final List<Map<String, dynamic>> productos = [
      {
        "nombre": "Boleto VIP",
        "precio": "\$150",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/boleto.jfif"
      },
      {
        "nombre": "Palomitas",
        "precio": "\$45",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/palomitas.jfif"
      },
      {
        "nombre": "Rueda Gigante",
        "precio": "Gratis",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/rueda.jpg"
      },
      {
        "nombre": "Hot Dog",
        "precio": "\$60",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/hotdog.jfif"
      },
      {
        "nombre": "Boleto Niño",
        "precio": "\$80",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/bolnino.png"
      },
      {
        "nombre": "Montaña Rusa",
        "precio": "Gratis",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/mont.jfif"
      },
      {
        "nombre": "Algodón Dulce",
        "precio": "\$35",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/algodon.jfif" // Agrega tu link de GitHub aquí
      },
      {
        "nombre": "Refresco",
        "precio": "\$30",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/refres.jfif"
      },
      {
        "nombre": "Pase Anual",
        "precio": "\$500",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/paseanual.jfif"
      },
      {
        "nombre": "Carrusel",
        "precio": "Gratis",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/carrusel.jpg"
      },
      {
        "nombre": "Casa Terror",
        "precio": "Gratis",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/casa.jfif"
      },
      {
        "nombre": "Nachos",
        "precio": "\$55",
        "img": "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/nachos.jfif"
      },
    ];

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        leading: IconButton(
          icon: const Icon(Icons.arrow_back, color: Colors.purple),
          onPressed: () => Navigator.pop(context),
        ),
        title: const Text("Explorar Todo",
            style: TextStyle(color: Colors.purple, fontWeight: FontWeight.bold)),
        backgroundColor: Colors.white,
        elevation: 0,
        actions: const [
          Icon(Icons.shopping_bag_outlined, color: Colors.purple),
          SizedBox(width: 15),
          Icon(Icons.person_outline, color: Colors.purple),
          SizedBox(width: 15),
        ],
      ),
      body: CustomScrollView(
        slivers: [
          // 1. Buscador
          SliverToBoxAdapter(
            child: Padding(
              padding: const EdgeInsets.all(20.0),
              child: TextField(
                decoration: InputDecoration(
                  hintText: "Buscar...",
                  prefixIcon: const Icon(Icons.search, color: Colors.purple),
                  filled: true,
                  fillColor: Colors.purple[50],
                  border: OutlineInputBorder(
                      borderRadius: BorderRadius.circular(15),
                      borderSide: BorderSide.none),
                ),
              ),
            ),
          ),

          // 2. GRID DE PRODUCTOS (3 COLUMNAS)
          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 20,
                childAspectRatio: 0.65,
              ),
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return _tarjetaProducto(
                    context,
                    productos[index]['nombre'],
                    productos[index]['precio'],
                    productos[index]['img'],
                  );
                },
                childCount: productos.length,
              ),
            ),
          ),

          // 3. SECCIÓN RECIENTEMENTE VISTO
          const SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.fromLTRB(20, 40, 20, 15),
              child: Text("Recientemente visto",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            ),
          ),

          SliverPadding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            sliver: SliverGrid(
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 3,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 0.65,
              ),
              delegate: SliverChildListDelegate([
                _tarjetaProducto(context, "Carrusel", "Gratis", "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/carrusel.jpg"),
                _tarjetaProducto(context, "Boleto Niño", "\$80", "https://raw.githubusercontent.com/SusiHinojos/imagenes_paraflutter_6J_Febrero_2026/refs/heads/main/bolnino.png"),
                const SizedBox(), 
              ]),
            ),
          ),
          const SliverToBoxAdapter(child: SizedBox(height: 30)),
        ],
      ),
    );
  }

  // WIDGET PARA RENDERIZAR CADA IMAGEN
  Widget _tarjetaProducto(BuildContext context, String nombre, String precio, String url) {
    return GestureDetector(
      onTap: () => Navigator.pushNamed(context, '/pantalla3'),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Expanded(
            child: Container(
              width: double.infinity,
              decoration: BoxDecoration(
                color: Colors.purple[50],
                borderRadius: BorderRadius.circular(15),
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(15),
                child: Image.network(
                  url,
                  fit: BoxFit.cover,
                  // Si no hay link todavía, muestra un icono de carga
                  errorBuilder: (context, error, stackTrace) => const Icon(
                    Icons.image_outlined,
                    color: Colors.purple,
                    size: 30,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(nombre, style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold), maxLines: 1),
          Text(precio, style: TextStyle(fontSize: 10, color: Colors.purple[700], fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}