import 'package:flutter/material.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Profile Card',
      debugShowCheckedModeBanner: false,
      home: const ProfileCard(),
    );
  }
  }
  class ProfileCard extends StatefulWidget {
    const ProfileCard({super.key});

    @override
    State<ProfileCard> createState() => _ProfileCardState();
  }

  class _ProfileCardState extends State<ProfileCard>{
    bool isDark = false;
    @override
    Widget build(BuildContext context) {
      return Scaffold(
        backgroundColor: isDark ? Colors.grey[850] : const Color.fromRGBO(49, 130, 189, 1),
        appBar: AppBar(
          title: Text('Profile Card', style:TextStyle(color: Colors.white ),),
          centerTitle: true,
          backgroundColor: isDark ? Colors.black : const Color.fromRGBO(8, 91, 156, 1),
          actions: [
            IconButton(
              onPressed: () {
                setState(() {
                  isDark = !isDark;
                });
              },
              icon: Icon(isDark ? Icons.wb_sunny_outlined : Icons.nightlight_round),
            )
          ],
        ),
        body: AnimatedContainer(
  duration: const Duration(milliseconds: 500), 
  color: isDark 
      ? Colors.grey[850] 
      : const Color.fromRGBO(49, 130, 189, 1),
  curve: Curves.easeInOut,
  child: Center(
    child: Card(
      color: isDark ? Colors.grey[800] : Colors.white,
      margin: const EdgeInsets.all(20),
      elevation: 10,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 32, horizontal: 16),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 100,
              backgroundImage: const AssetImage('assets/luffy.jpg'),
              backgroundColor: isDark
                  ? Colors.grey[700]
                  : const Color.fromARGB(255, 13, 3, 14),
            ),
            const SizedBox(height: 16),
            Text(
              "User",
              style: TextStyle(
                fontSize: 22,
                fontFamily: 'Pacifico',
                color: isDark ? Colors.white : Colors.black,
              ),
            ),
            Text(
              "Flutter Developer",
              style: TextStyle(
                fontSize: 16,
                color: isDark ? Colors.white70 : Colors.grey[700],
                letterSpacing: 2.5,
                fontWeight: FontWeight.bold,
                fontFamily: 'Source Sans Pro',
              ),
            ),
            Divider(
              color: Colors.blueGrey,
              thickness: 1,
              indent: 50,
              endIndent: 50,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.phone, color: Colors.blueGrey),
                const SizedBox(width: 8),
                Text(
                  "+216 23 111 222",
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? Colors.white70 : Colors.grey[700],
                    fontFamily: 'Source Sans Pro',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.email, color: Colors.blueGrey),
                const SizedBox(width: 8),
                Text(
                  "USER@example.com",
                  style: TextStyle(
                    fontSize: 16,
                    color: isDark ? Colors.white70 : Colors.grey[700],
                    fontFamily: 'Source Sans Pro',
                  ),
                ),
              ],
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: isDark
                    ? Colors.grey[700]
                    : const Color.fromRGBO(49, 130, 189, 1),
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
              ),
              child: const Text("Let's Connect!"),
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
