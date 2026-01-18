import 'package:flutter/material.dart';
import 'package:prscticeprojects/qutocard.dart';
import 'quote.dart';



void main() => runApp(MaterialApp(home: Qoates()));

class Qoates extends StatefulWidget {
  const Qoates({super.key});

  @override
  State<Qoates> createState() => _QoatesState();
}

class _QoatesState extends State<Qoates> {
  List<Quote> Quates = [
    Quote(
      author: 'Oscar Wilde',
      text: 'Be yourself; everyone else is Be yourself; everyone else is  ',
    ),
    Quote(
      author: 'Oscar Wilde',
      text: 'I have nothing to declare except  I have nothing to declare except  ',
    ),
    Quote(
      author: 'Oscar Wilde',
      text: 'The truth is rarely pure and  The truth is rarely pure and  ',
    ),
  ];

  // Widget QuoteTemplate(Quote Quote) {
  //   return Padding(
  //     padding: const EdgeInsets.fromLTRB(16, 16, 16, 0),
  //     child: Quotecard(quote: Quote),
  //
  //   );
  // }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[400],

      appBar: AppBar(
        title: Text("List"),
        centerTitle: true,
        backgroundColor: Colors.red[600],
      ),

      body: Column(
        // mainAxisAlignment: MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.center,

        children: [


          ...Quates.map((quote) =>  Quotecard(
              quote: quote,
            delete : () {
                setState(() {
                  Quates.remove(quote);
                });



            },

          )).toList(),
        ],
      ),

    );
  }
}
