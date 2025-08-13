import 'package:flutter/material.dart';


class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  @override
  Widget build(BuildContext context) {
    void dialog(BuildContext context) {
      showDialog(
        context: context,
        builder: (BuildContext context) {
          return AlertDialog(
            title: Text("Berhasil"),
            content: Text("Data Berhasil Diubah"),
          );
        },
      );
    }

    return Scaffold(
      appBar: AppBar(
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
        title: Text(widget.title),
      ),
      body: Padding(
        //padding di android studio
        padding: EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Column(
                children: [
                  Text(
                    "profile",
                    style: TextStyle(fontSize: 30, fontWeight: FontWeight.bold),
                  ),
                  // Foto profil dengan tombol edit
                  Stack(
                    alignment: Alignment.bottomRight,
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage(
                          "https://i.pinimg.com/1200x/fc/bd/af/fcbdaf6e3e947a1feb37bfb9e062c6fe.jpg",
                        ),
                        radius: 70,
                      ),
                      Positioned(
                        bottom: 0,
                        right: 0,
                        child: CircleAvatar(
                          radius: 20,
                          backgroundColor: Colors.deepPurple,
                          child: IconButton(
                            padding: EdgeInsets.zero,
                            icon: Icon(
                              Icons.edit,
                              size: 18,
                              color: Colors.white,
                            ),
                            onPressed: () {
                              ScaffoldMessenger.of(context).showSnackBar(
                                SnackBar(content: Text('Ganti foto profile')),
                              );
                            },
                          ),
                        ),
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                ],
              ),
            ),

            // Card informasi profil
            Card(
              elevation: 4,
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  children: [
                    ListTile(
                      leading: Icon(Icons.person, color: Colors.deepPurple),
                      title: Text(
                        "Nama",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("shakilaaaa"),
                    ),
                    Divider(color: Colors.grey.shade300),
                    ListTile(
                      leading: Icon(Icons.email, color: Colors.deepPurple),
                      title: Text(
                        "Email",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("shakilaaaa@example.com"),
                    ),
                    Divider(color: Colors.grey.shade300),
                    ListTile(
                      leading: Icon(Icons.phone, color: Colors.deepPurple),
                      title: Text(
                        "Phone",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text("0987654321"),
                    ),
                    Divider(color: Colors.grey.shade300),
                    ListTile(
                      leading: Icon(Icons.info, color: Colors.deepPurple),
                      title: Text(
                        "About Me",
                        style: TextStyle(fontWeight: FontWeight.bold),
                      ),
                      subtitle: Text(
                        "Lorem ipsum dolor sit amet, consectetur adipiscing elit...",
                      ),
                    ),
                  ],
                ),
              ),
            ),

            SizedBox(height: 20),

            // Tombol Update Profile
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.deepPurple,
                  foregroundColor: Colors.white,
                ),
                onPressed: () {
                  dialog(context);
                },
                child: Text("Update Profile", style: TextStyle(fontSize: 20)),
              ),
            ),

            // Image.network(
            //   "https://upload.wikimedia.org/wikipedia/commons/4/47/PNG_transparency_demonstration_1.png",
            //   width: 200.0,
            //   height: 200.0,
            //   fit: BoxFit.cover,
            // ),
          ],
        ),
      ),
      bottomNavigationBar: BottomNavigationBar(
      currentIndex: 1, // Posisi Profile
      onTap: (index) {
        if (index == 0) {
          Navigator.pushNamed(context, '/'); // Balik ke Home
        }
      },
      items: const [
        BottomNavigationBarItem(
          icon: Icon(Icons.home),
          label: 'Home',
        ),
        BottomNavigationBarItem(
          icon: Icon(Icons.person),
          label: 'Profile',
        ),
      ],
    ),

    );
  }
}