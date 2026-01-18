import 'package:flutter/material.dart';
import 'package:prscticeprojects/quote.dart';

class Quotecard extends StatelessWidget {
  final Quote quote;
  final Function delete;

  Quotecard({required this.quote ,  required this.delete});

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.all(15),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.center,
        mainAxisAlignment: MainAxisAlignment.center,
        children: <Widget>[
          Text(
            quote.text,
            style: TextStyle(fontSize: 18.0, color: Colors.brown[400]),
          ),
          SizedBox(height: 10),
          Text(
            quote.author,
            style: TextStyle(fontSize: 18.0, color: Colors.brown[400]),
          ),
          SizedBox(height: 8.0),

          TextButton.icon(onPressed: () {
            delete();

          },
              label: Text("delete icon"),
            icon: Icon(Icons.delete),
          
          ),
        ],
      ),
    );
  }
}
