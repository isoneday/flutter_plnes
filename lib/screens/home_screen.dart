import 'package:flutter/material.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Home",
          style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.blue,
        centerTitle: false,
        leading: Icon(Icons.home, color: Colors.white),
        actions: [
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.search, color: Colors.white),
          ),
          IconButton(
            onPressed: () {},
            icon: Icon(Icons.settings, color: Colors.white),
          ),
        ],
      ),
      backgroundColor: Colors.pink,
      body: SingleChildScrollView(
        child: Center(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 20,
              left: 10,
              right: 10,
              bottom: 150,
            ),
            child: Column(
              children: [
                Icon(Icons.flutter_dash, color: Colors.blue[200], size: 50),
                Image.network(
                  "https://thumb.wikimedia.org/wikipedia/commons/thumb/2/20/Logo_PLN.svg/3840px-Logo_PLN.svg.png",
                  scale: 20,
                ),
                Image.asset("assets/images/inatechno.png"),
                SizedBox(height: 10),
                Text(
                  "PLN Electricity Services",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 30,
                  ),
                ),
                Padding(
                  padding: const EdgeInsets.only(top: 20),
                  child: Text("status"),
                ),
                Image.asset("assets/images/inatechno.png"),
                SizedBox(
                  width: double.infinity,
                  height: 50,
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.amber,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(40)
                      )
                    ),
                    onPressed: () {}, child: Text("Masuk")),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
