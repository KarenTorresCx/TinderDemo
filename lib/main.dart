import 'package:flutter/material.dart';
import 'package:flutter_application_1/widgets/Perfil.dart';
import 'package:flutter_application_1/widgets/Swipe.dart';
import 'package:flutter_application_1/widgets/Menu.dart';
import 'package:google_fonts/google_fonts.dart';

void main() {
  runApp(const MainApp());
}

class MainApp extends StatefulWidget {
  const MainApp({super.key});

  @override
  State<MainApp> createState() => _MainAppState();
}

class _MainAppState extends State<MainApp> {
  bool _isDarkTheme = true; // Default to dark theme

  void _toggleTheme() {
    setState(() {
      _isDarkTheme = !_isDarkTheme;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Sample App',
      theme: _isDarkTheme
          ? ThemeData(
              brightness: Brightness.dark,
              primaryColor: Colors.black,
              scaffoldBackgroundColor: Colors.black,
              textTheme: GoogleFonts.montserratTextTheme(ThemeData.dark().textTheme),
              iconTheme: const IconThemeData(color: Colors.white),
            )
          : ThemeData(
              brightness: Brightness.light,
              primaryColor: Colors.white,
              scaffoldBackgroundColor: Colors.white,
              textTheme: GoogleFonts.montserratTextTheme(ThemeData.light().textTheme),
              iconTheme: const IconThemeData(color: Colors.black),
            ),
      home: HomeScreen(onThemeToggle: _toggleTheme, isDarkTheme: _isDarkTheme),
    );
  }
}

class HomeScreen extends StatefulWidget {
  final VoidCallback onThemeToggle;
  final bool isDarkTheme;

  const HomeScreen({super.key, required this.onThemeToggle, required this.isDarkTheme});

  @override
  State<HomeScreen> createState() => _HomeScreen();
}

class _HomeScreen extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _pages = [
    const InicioTab(),
    const PerfilTab(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        leading: Builder(
          builder: (BuildContext context) {
            return IconButton(
              icon: const Icon(Icons.menu),
              tooltip: 'Menú',
              onPressed: () {
                Scaffold.of(context).openDrawer();
              },
            );
          },
        ),
        title: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Icon(
                Icons.local_fire_department_rounded,
                color: Color.fromARGB(230, 255, 3, 3),
                size: 30,
              ),
            const SizedBox(width: 8),
            Text(
              'Tinder Demo',
              style: GoogleFonts.montserrat(
                fontSize: 25,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        titleTextStyle: const TextStyle(color: Color.fromARGB(230, 255, 3, 3),),
        backgroundColor: Theme.of(context).primaryColor,
        centerTitle: true,
        actions: <Widget>[
          IconButton(
            icon: const Icon(Icons.notifications),
            tooltip: 'Notificaciones',
            onPressed: () {},
          ),
          IconButton(
            icon: const Icon(Icons.settings),
            tooltip: 'Configuración',
            onPressed: () {},
          ),
        ],
      ),
      drawer: BaseDrawer(onThemeToggle: widget.onThemeToggle, isDarkTheme: widget.isDarkTheme),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.local_fire_department_rounded),
            label: 'Inicio',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person),
            label: 'Perfil',
          ),
        ],
        currentIndex: _selectedIndex,
        selectedItemColor:Color.fromARGB(230, 255, 3, 3),
        onTap: _onItemTapped,
      ),
    );
  }
}

class BaseDrawer extends StatelessWidget {
  final VoidCallback onThemeToggle;
  final bool isDarkTheme;

  const BaseDrawer({super.key, required this.onThemeToggle, required this.isDarkTheme});

  @override
  Widget build(BuildContext context) {
    return Drawer(
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          UserAccountsDrawerHeader(
            accountName: const Text('Sophie 💙'),
            accountEmail: const Text('sophie@example.com'),
            currentAccountPicture:CircleAvatar(
                    backgroundImage: AssetImage('2.jpg'),
                    radius: 60,
                  ),
            decoration: BoxDecoration(color: Theme.of(context).primaryColor),
          ),
          ListTile(
            leading: const Icon(Icons.dashboard),
            title: const Text('Actualizaciones'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('No tienes actualizaciones')),
              );
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: const Icon(Icons.newspaper),
            title: const Text('Noticias'),
            onTap: () {
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Estás al día con las noticias')),
              );
              Navigator.pop(context);
            },
          ),
          ListTile(
            leading: Icon(isDarkTheme ? Icons.light_mode : Icons.dark_mode),
            title: Text(isDarkTheme ? 'Tema Claro' : 'Tema Oscuro'),
            onTap: () {
              onThemeToggle();
              Navigator.pop(context);
            },
          ),
        ],
      ),
    );
  }
}

class InicioTab extends StatelessWidget {
  const InicioTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Swipe(),
          const Menu(),
        ],
      ),
    );
  }
}

class PerfilTab extends StatelessWidget {
  const PerfilTab({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          const Text(
            'Tu perfil',
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),
          const Perfil(),
          const SizedBox(height: 20),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              IconButton(
                icon: const Icon(Icons.edit),
                onPressed: () {},
                tooltip: 'Editar perfil',
              ),
              IconButton(
                icon: const Icon(Icons.qr_code),
                onPressed: () {},
                tooltip: 'Escanear código QR',
              ),
            ],
          ),
        ],
      ),
    );
  }
}