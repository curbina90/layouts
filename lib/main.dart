import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

// Widget principal de la aplicación
class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomeScreen(),
    );
  }
}

// Pantalla principal
class HomeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(

      // AppBar con acceso al perfil
      appBar: AppBar(
        title: Text("Citas Médicas"),
        actions: [
          // Se usa IconButton para acceso rápido al perfil
          IconButton(
            icon: Icon(Icons.person),
            onPressed: () {},
          )
        ],
      ),

      // Se usa Column para organizar los elementos principales verticalmente
      // porque representa la jerarquía natural de información (de arriba hacia abajo)
      body: Column(
        children: [

          // SECCIÓN PRÓXIMA CITA

          // Se usa Container para dar estilo y separación visual
          Container(
            width: double.infinity,
            margin: EdgeInsets.all(12),
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.blue.shade100,
              borderRadius: BorderRadius.circular(12),
            ),

            // Se usa Column interna para organizar texto y botón verticalmente
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  "Próxima Cita",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 8),

                Text("Dr. Juan Pérez"),
                Text("15 Feb 2026 - 10:30 AM"),

                SizedBox(height: 10),

                // Row para organizar botones horizontalmente
                Row(
                  mainAxisAlignment: MainAxisAlignment.end,
                  children: [
                    ElevatedButton(
                      onPressed: () {},
                      child: Text("Ver detalles"),
                    ),
                  ],
                )
              ],
            ),
          ),

          // SECCIÓN NOTIFICACIONES

          // Stack permite superponer elementos (ej: badge de notificaciones)
          Stack(
            children: [
              Container(
                width: double.infinity,
                margin: EdgeInsets.symmetric(horizontal: 12),
                padding: EdgeInsets.all(16),
                decoration: BoxDecoration(
                  color: Colors.orange.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Text(
                  "Tiene 2 notificaciones importantes",
                  style: TextStyle(fontSize: 16),
                ),
              ),

              // Positioned dentro de Stack para ubicar el badge
              Positioned(
                right: 20,
                top: 8,
                child: CircleAvatar(
                  radius: 10,
                  backgroundColor: Colors.red,
                  child: Text(
                    "2",
                    style: TextStyle(fontSize: 12, color: Colors.white),
                  ),
                ),
              )
            ],
          ),

          SizedBox(height: 15),

          // SECCIÓN OPCIONES PRINCIPALES 

          // Expanded permite que el GridView ocupe el espacio restante
          // Justificación: mantiene diseño flexible en diferentes tamaños de pantalla
          Expanded(

            // GridView organiza opciones en forma de cuadrícula
            // Justificación: mejora la visualización de acciones principales
            child: GridView.count(
              crossAxisCount: 2, // 2 columnas
              padding: EdgeInsets.all(12),
              crossAxisSpacing: 10,
              mainAxisSpacing: 10,

              children: [

                // Tarjeta: Agendar nueva cita
                Container(
                  decoration: BoxDecoration(
                    color: Colors.green.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.add_circle, size: 40),
                      SizedBox(height: 8),
                      Text("Agendar Cita"),
                    ],
                  ),
                ),

                // Tarjeta: Historial de citas
                Container(
                  decoration: BoxDecoration(
                    color: Colors.purple.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.history, size: 40),
                      SizedBox(height: 8),
                      Text("Historial"),
                    ],
                  ),
                ),

                // Tarjeta: Notificaciones
                Container(
                  decoration: BoxDecoration(
                    color: Colors.yellow.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.notifications, size: 40),
                      SizedBox(height: 8),
                      Text("Notificaciones"),
                    ],
                  ),
                ),

                // Tarjeta: Perfil
                Container(
                  decoration: BoxDecoration(
                    color: Colors.red.shade100,
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.person, size: 40),
                      SizedBox(height: 8),
                      Text("Mi Perfil"),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
