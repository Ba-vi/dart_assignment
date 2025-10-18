import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key}); 

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const ProfileCard(), 
    );
  }
}

class ProfileCard extends StatelessWidget {
  const ProfileCard({super.key}); 

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor:  Color.fromARGB(255, 241, 80, 233),
      body: Center(
        child: Card(
          elevation: 8,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
            // adding a border on my profile card
             side: const BorderSide( 
              color: Color.fromARGB(255, 95, 124, 252), 
              width: 3, // thickness of border
            ),
          ),
          color: Colors.white,
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                // Profile Picture
                CircleAvatar(
                  radius: 60,
                  
                  backgroundImage: AssetImage('assets/violah.jpg'),
                  
                ),
                const SizedBox(height: 15),
                // Name
                const Text(
                  'Bakuweera Violah',
                  style: TextStyle(
                    fontSize: 24,
                    fontWeight: FontWeight.bold,
                    color: Color.fromARGB(255, 7, 7, 7),
                    
                  ),
                ),
                const SizedBox(height: 10),
                // Title / Bio
                const Text(
                  'Student',
                  style: TextStyle(fontSize: 16, color: Color.fromARGB(255, 241, 80, 233)),
                ),
                const SizedBox(height: 0),
                // my  Contact information
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.phone, color: Color.fromARGB(255, 241, 80, 233)),
                    SizedBox(width: 5),
                    Text('0744069732/0769045275'),
                  ],
                ),
                
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.location_on, color: Color.fromARGB(255, 241, 80, 233)),
                    SizedBox(width: 5),
                    Text('Kamwokya, Kampala'),
                  ],
                ),
                Row(
                  mainAxisSize: MainAxisSize.min,
                  children: const [
                    Icon(Icons.email, color: Color.fromARGB(255, 241, 80, 233)),
                    SizedBox(width: 5),
                    Text('bakuweeraviola85@gmail.com'),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
