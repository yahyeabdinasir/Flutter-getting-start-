import 'package:flutter/material.dart';

void main() => runApp(layout());

class layout extends StatelessWidget {
  const layout({super.key});

  @override
  Widget build(BuildContext context) {
    const String apptitle = "flutter layout";
    const String greeting = "this si the body of the app";
    return MaterialApp(

      title: apptitle,
      home: Scaffold(
        appBar: AppBar(
          title: Text(apptitle),
          backgroundColor: Colors.red[400],
          centerTitle: true,
          foregroundColor: Colors.grey[700],
        ),
        body: Padding(
          padding: EdgeInsets.all(32.0),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Padding(
                      padding: const EdgeInsets.only(bottom: 2),

                      child: Text(
                        "hello",
                        style: TextStyle(
                          color: Colors.grey,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                    Text("hello", style: TextStyle(color: Colors.grey[500] , fontWeight: FontWeight.bold)),
                  ],
                ),
              ),
              Icon(Icons.star, color: Colors.red[500]),
              Text("41"),
            ],
          ),

        ),
      ),
    );
  }
}
