import 'package:flutter/material.dart';
import 'login.dart';
import 'createaccount.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: const HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Effilink Solutions"),
        backgroundColor: Colors.green,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset("images/welcome.png"),
            ElevatedButton(onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (BuildContext context)=> const login(),
                )
              );
            }, child: Text('Login'),
            ),

               ElevatedButton(onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (BuildContext context)=> const Createaccount(),
                )
              );
            }, child: Text('Create Account'),
            ),

          ],
        ),
      ),
    );
  }
}
