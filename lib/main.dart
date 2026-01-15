// import 'package:flutter/material.dart';
// import 'quote.dart';
//
// // list flutter projects
//
// void main() => runApp(MaterialApp(home: Qoates()));
//
// class Qoates extends StatefulWidget {
//   const Qoates({super.key});
//
//   @override
//   State<Qoates> createState() => _QoatesState();
// }
//
// class _QoatesState extends State<Qoates> {
//   List<Quoteaaa> Quates = [
//     Quoteaaa(
//       author: 'Oscar Wilde',
//       text: 'Be yourself; everyone else is already taken',
//     ),
//     Quoteaaa(
//       author: 'Oscar Wilde',
//       text: 'I have nothing to declare except my genius',
//     ),
//     Quoteaaa(
//       author: 'Oscar Wilde',
//       text: 'The truth is rarely pure and never simple',
//     ),
//   ];
//
//   Widget QuoteTemplate(Quoteaaa) {
//     return Padding(
//       padding: const EdgeInsets.fromLTRB(16,16, 16,0),
//       child: Card(
//         margin: EdgeInsets.all(10),
//         child: Column(
//           crossAxisAlignment: CrossAxisAlignment.stretch,
//           children: <Widget>[
//
//             Text(
//               Quoteaaa.text,
//               style: TextStyle(fontSize: 18.0, color: Colors.brown[400]),
//             ),
//             SizedBox(height: 10),
//             Text(
//               Quoteaaa.author,
//               style: TextStyle(fontSize: 18.0, color: Colors.brown[400]),
//             ),
//           ],
//         ),
//       ),
//     );
//   }
//
//   int my_value = 0;
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       backgroundColor: Colors.grey[400],
//
//       appBar: AppBar(
//         title: Text("List"),
//         centerTitle: true,
//         backgroundColor: Colors.red[600],
//       ),
//
//       body: Column(
//         // mainAxisAlignment: MainAxisAlignment.,
//
//         children: [
//           //     text input from the user with the place holder and so on
//           // TextField(
//           //   decoration: InputDecoration(hintText: "hi there "),
//           //   style: TextStyle(
//           //     color: Colors.amberAccent,
//           //     fontWeight: FontWeight.bold,
//           //     fontSize: 20,
//           //     letterSpacing: 3,
//           //
//           //     backgroundColor: Colors.grey[600],
//           //
//           //
//           //
//           //   ),
//           // ),
//
//           //  this will print the things inside of the on tapped whenever we clicked the buttons
//           //       GestureDetector(
//           //       onTap: () { print('Tapped!'); },
//           //     child: Container(color: Colors.blue, width: 100, height: 100)
//           // ),
//           Text(
//             "hello there $my_value",
//             textAlign: TextAlign.center,
//             style: TextStyle(fontSize: 20, color: Colors.blue[700]),
//           ),
//           // it's also can be used like this for arrow function or lambarda function '
//           // ...Quates.map((quote) =>
//           //     Text("${quote.text} — ${quote.author}")
//           // ).toList(),
//           //   so this code it iterating the our list items we define the variable and then we extract the instance of the object
//           ...Quates.map((quote) => QuoteTemplate(quote)).toList()
//           ,
//         ],
//       ),
//
//       floatingActionButton: FloatingActionButton(
//         onPressed: () {
//           setState(() {
//             my_value += 1;
//           });
//         },
//         child: Icon(Icons.add),
//         foregroundColor: Colors.red[600],
//       ),
//     );
//   }
// }

//
// import 'package:flutter/material.dart';
// import 'jokes.dart';
//
//
// void main() => runApp(MaterialApp(home: my_testing()));
//
//
// class my_testing extends StatefulWidget {
//   const my_testing({super.key});
//
//   @override
//   State<my_testing> createState() => _my_testingState();
// }
//
// class _my_testingState extends State<my_testing> {
//   List <Jokes> joke = [
//
//
//   Jokes (name: " yahey farah " , age: "yahye farah age"),
//   Jokes(name: " yahey farah " , age: "yahye farah age"),
//   Jokes(name: " yahey farah " , age: "yahye farah age"),
//
//   ];
//
//
//
//
//
//   @override
//   Widget build(BuildContext context) {
//
//   String my_title = "testing the flutter";
//   return Scaffold(
//   backgroundColor: Colors.grey[400],
//
//
//   appBar: AppBar(
//   title: Text(my_title),
//   backgroundColor: Colors.red[400],
//   centerTitle: true,
//   ),
//
//
//   body: Padding(
//   padding: EdgeInsets.fromLTRB(40,10,20,0),
//   child: Column(
//   mainAxisAlignment: MainAxisAlignment.center,
//   crossAxisAlignment: CrossAxisAlignment.center,
//   children: [
//   Text(
//
//   "this is the body" ,
//
//   ),
//
//     ...joke.map((jokess) =>  Text('${jokess.name} - ${jokess.age} ')).toList(),
//
//
//
//   ],
//
// ),
//
//
//
// );
//
//
//
// }
// }

//   ),

import 'package:flutter/material.dart';

// void main() {
//   runApp(MaterialApp(home: routing());
//
// }

void main() => runApp(const routing());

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
      appBar: AppBar(title: Text("first navigation")),

      floatingActionButton: FloatingActionButton(
        onPressed: () {
          Navigator.push(
              context,
              MaterialPageRoute(builder:
              (context) =>  SecoundRoute(),
              ),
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
          }

      ),

      ),



    );
  }
}


//
//
//
//
//
// body: Container(
//   margin: EdgeInsets.all(40),
// child: Padding(
//
//
//   padding: EdgeInsets.all(20),
//
//   child: Form(
//     child: Text(
//       "helllo there "
//
//
//     )
//     ,
//   ),
//
// ),
// ),
//
//

//
//
//
//
//
//     );
//
//   }
// }
