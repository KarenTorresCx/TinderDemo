import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class Perfil extends StatefulWidget {
  const Perfil({super.key});

  @override
  State<Perfil> createState() => _PerfilState();
}

class _PerfilState extends State<Perfil> {
  @override
  Widget build(BuildContext context) {
    return Center(
      child: Card(
        child: SizedBox(
          width: 500,
          height: 700,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const SizedBox(height: 20),
                CircleAvatar(
                  backgroundColor: Color.fromARGB(230, 255, 3, 3),
                  radius: 105,
                  child: CircleAvatar(
                    backgroundImage: AssetImage('2.jpg'),
                    radius: 100,
                  ),
                ),
                const SizedBox(height: 10),
                Text(
                  'Sophie 💙',
                  style: GoogleFonts.poppins(
                    fontSize: 30,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                Text(
                  '@Sophie1234',
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontStyle: FontStyle.italic,
                  ),
                ),
                const SizedBox(height: 10),
                ListTile(
                  leading: const Icon(Icons.email),
                  title: Text('sophie@example.com'),
                ),
                ListTile(
                  leading: const Icon(Icons.discord),
                  title: Text('sophie#1234'),
                ),
                ListTile(
                  leading: const Icon(Icons.show_chart_rounded),
                  title: Text('Seguidores: 1000'),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}