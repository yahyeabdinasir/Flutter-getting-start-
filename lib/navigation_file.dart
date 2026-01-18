import 'package:flutter/material.dart';
void main() => runApp(routing());

class routing extends StatelessWidget {
  const routing({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(home: FirstRoute());
  }
}

class FirstRoute extends StatelessWidget {
  const FirstRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("first navigation"),
        backgroundColor: Colors.red[400],
        centerTitle: true,
      ),

      floatingActionButton: FloatingActionButton(
        onPressed: () {

          Navigator.push(
            context,
            MaterialPageRoute(builder: (context) => SecoundRoute()),
          );

        },
      ),
    );
  }
}

class SecoundRoute extends StatelessWidget {
  const SecoundRoute({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("this is the Secound screen"),
        backgroundColor: Colors.red[400],
      ),

      body: Center(
        child: ElevatedButton(
          child: Text("go back to home"),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
      ),
    );
  }
}