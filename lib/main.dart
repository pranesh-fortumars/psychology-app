
import 'package:clarity_mind/screens/auth/login_screen.dart';
import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:firebase_core/firebase_core.dart';
import 'firebase_options.dart';

import 'package:clarity_mind/screens/home/home_screen.dart';
import 'package:clarity_mind/screens/therapists/therapists_screen.dart';
import 'package:clarity_mind/screens/appointments/appointments_screen.dart';
import 'package:clarity_mind/screens/profile/profile_screen.dart';

import 'package:clarity_mind/screens/home/admin_home_screen.dart';
import 'package:clarity_mind/screens/home/therapist_home_screen.dart';
import 'package:clarity_mind/screens/home/user_home_screen.dart';


void main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );
  runApp(const ClarityMindApp());
}

class ClarityMindApp extends StatelessWidget {
  const ClarityMindApp({super.key});

  @override
  Widget build(BuildContext context) {
    const Color primarySeedColor = Color(0xFFB0C4DE); // A soft, pale blue

    final TextTheme appTextTheme = TextTheme(
      displayLarge: GoogleFonts.montserrat(fontSize: 57, fontWeight: FontWeight.w300),
      titleLarge: GoogleFonts.montserrat(fontSize: 22, fontWeight: FontWeight.w400),
      bodyMedium: GoogleFonts.openSans(fontSize: 14, fontWeight: FontWeight.w400),
      headlineMedium: GoogleFonts.montserrat(fontSize: 28, fontWeight: FontWeight.w500),
    );

    final ThemeData theme = ThemeData(
      useMaterial3: true,
      colorScheme: ColorScheme.fromSeed(
        seedColor: primarySeedColor,
        brightness: Brightness.light,
        primary: const Color(0xFFB0C4DE),
        onPrimary: Colors.black87,
        secondary: const Color(0xFFCFCFC4),
        onSecondary: Colors.black87,
        background: const Color(0xFFF5F5F5),
        onBackground: Colors.black87,
        surface: Colors.white,
        onSurface: Colors.black87,
      ),
      textTheme: appTextTheme,
      appBarTheme: AppBarTheme(
        backgroundColor: Colors.transparent,
        elevation: 0,
        titleTextStyle: GoogleFonts.montserrat(fontSize: 24, fontWeight: FontWeight.w500, color: Colors.black87),
      ),
    );

    return MaterialApp(
      title: 'ClarityMind',
      theme: theme,
      home: const AuthWrapper(),
    );
  }
}

class AuthWrapper extends StatelessWidget {
  const AuthWrapper({super.key});

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<User?>(
      stream: FirebaseAuth.instance.authStateChanges(),
      builder: (context, snapshot) {
        if (snapshot.connectionState == ConnectionState.waiting) {
          return const Scaffold(
            body: Center(
              child: CircularProgressIndicator(),
            ),
          );
        }
        if (snapshot.hasData) {
          return FutureBuilder<DocumentSnapshot>(
            future: FirebaseFirestore.instance.collection('users').doc(snapshot.data!.uid).get(),
            builder: (BuildContext context, AsyncSnapshot<DocumentSnapshot> snapshot) {
              if (snapshot.hasError) {
                return const Scaffold(body: Center(child: Text("Something went wrong")));
              }

              if (snapshot.connectionState == ConnectionState.done) {
                Map<String, dynamic> data = snapshot.data!.data() as Map<String, dynamic>;
                String role = data['role'];

                if (role == 'admin') {
                  return const AdminHomeScreen();
                } else if (role == 'therapist') {
                  return const TherapistHomeScreen();
                } else {
                  return const UserHomeScreen();
                }
              }

              return const Scaffold(body: Center(child: CircularProgressIndicator()));
            },
          );
        }
        return const LoginScreen();
      },
    );
  }
}


class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _widgetOptions = <Widget>[
    HomeScreen(),
    TherapistsScreen(),
    AppointmentsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Center(
        child: _widgetOptions.elementAt(_selectedIndex),
      ),
      bottomNavigationBar: BottomNavigationBar(
        items: const <BottomNavigationBarItem>[
          BottomNavigationBarItem(
            icon: Icon(Icons.home_outlined),
            activeIcon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search_outlined),
            activeIcon: Icon(Icons.search),
            label: 'Therapists',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_today_outlined),
            activeIcon: Icon(Icons.calendar_today),
            label: 'Appointments',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.person_outline),
            activeIcon: Icon(Icons.person),
            label: 'Profile',
          ),
        ],
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        backgroundColor: Colors.white,
        selectedItemColor: Theme.of(context).colorScheme.primary,
        unselectedItemColor: Colors.grey.shade600,
        type: BottomNavigationBarType.fixed,
        elevation: 10,
      ),
    );
  }
}
