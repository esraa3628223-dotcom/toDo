// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget{
//   const MyApp({super.key});
//
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(
//       debugShowCheckedModeBanner: false,
//       home: Task(),
//     );
//   }
//
// }
// List<String> names = [
//   'John',
//   'Alice',
//   'Bob',
//   'Eve',
//   'Charlie',
//   'David',
//   'Frank',
//   'Grace',
//   'Hannah',
//   'Ivy'
// ];
//
// class RowItemBuilder extends StatelessWidget {
//   const RowItemBuilder({super.key,required this.name});
//
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         CircleAvatar(radius: 30, backgroundColor: Colors.blue),
//         SizedBox(height: 30),
//         Text(name),
//       ],
//     );
//
//
//   }
// }
//
//
// class Task extends StatelessWidget {
//   const Task({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//         appBar: AppBar(
//
//           leading: Icon(Icons.arrow_back, color: Colors.deepPurple,),
//           title: Text('Hello, Esraa 👋', style: TextStyle(
//               color: Colors.blueGrey,
//               fontSize: 20,
//               fontWeight: FontWeight.w600
//           ),),
//           actions: [
//             Text('data'),
//             SizedBox(width: 20,),
//             Icon(Icons.check_circle)
//           ],
//
//         ),
//
//
//
// body: Column(
//   children: [
//      Row(
// children: [
// SingleChildScrollView(
// scrollDirection: Axis.horizontal,
//   child: Row(
//     children: [
//       for (int i = 0; i < 10; i++)
//         RowItemBuilder(),
//     ],
//
//     ),
// ),
// ],


//   body: Column(
//     children: [
//       Center(child: Text('Hi', style: TextStyle(
//         fontSize: 30,
//       ))),
//       Container(
//         height: 100,
//         width: 100,
//         decoration: BoxDecoration(
//           shape: BoxShape.circle,
//           color: Colors.red,
//           border: Border.all(
//               color: Colors.black,
//               width: 2
//         ),
//       )),
//       SizedBox(width: 80,),
//
//       Column(
//         children: [
//           Container(
//
//             child:  Text('Hello'),
//           )
//       ]) ,
//       SizedBox(height: 50,),
//
//
//
//
//
//
//
//
//     ],
//   )

//       body:Column(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.center,
//
//         children: [
//           Expanded(
//             child: Container(
//
//             decoration: BoxDecoration(
//                    shape: BoxShape.rectangle,
//                      border: Border.all(
//                          color: Colors.black,
//                          width: 2
//                   ),
//                 ),
//               alignment: Alignment.bottomCenter,
//               child: Text('Offer 1'),
//             ),
//           ),
//
//           SizedBox(height: 40,),
//
//
//           Expanded(
//             child: Container(
//               decoration: BoxDecoration(
//                 shape: BoxShape.rectangle,
//                 border: Border.all(
//                     color: Colors.black,
//                     width: 2
//                 ),
//               ),
//               alignment: Alignment.bottomCenter,
//               child: Text('Offer 2'),
//             ),
//           )
//
//         ],
//       )
//
//
//
//
//     );
//   }
// }
//
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.grey,
//         leading: Icon(Icons.arrow_back, color: Colors.deepPurple,),
//         title: Text('Hello', style: TextStyle(
//             color: Colors.cyan,
//             fontSize: 30,
//             fontWeight: FontWeight.w900
//         ),),
//         actions: [
//           Text('data'),
//           SizedBox(width: 20,),
//           Icon(Icons.check_circle)
//         ],
//
//       ),
//
//       body: Row(
//         mainAxisAlignment: MainAxisAlignment.start,
//         crossAxisAlignment: CrossAxisAlignment.start,
//         children: [
//           Center(child: Text('Hello')),
//           Container(
//               decoration: BoxDecoration(
//                   boxShadow: [
//                     BoxShadow(
//                         offset: Offset(0, 10),
//                         color: Colors.grey,
//                         blurRadius: 15,
//                         spreadRadius: 10
//                     )
//                   ]
//               ),
//               child: Icon(Icons.eighteen_mp, size: 60,)),
//
//
//           Container(
//             child: Text('Hello World Hi Ahmed ', style: TextStyle(
//                 fontSize: 30,
//                 backgroundColor: Colors.amber,
//                 letterSpacing: -1,
//                 wordSpacing: 5,
//                 decoration: TextDecoration.underline,
//                 decorationColor: Colors.red,
//                 decorationThickness: 2,
//                 decorationStyle: TextDecorationStyle.dashed
//             ),),

//)]
//)


//       body: Center(
//         child:SelectionArea(
//         child: Column(
//          children: [
//             Center(
//               child:
//                 Text(
//                    'Welcome to Flutter',
//                    textAlign: TextAlign.left,
//                    textDirection: TextDirection.ltr,
//
//                   style: TextStyle(
//                     fontSize: 24,
//                     color: Colors.purple,
//                     fontWeight: FontWeight.w700,
//
//
//                 ),
//                         ),
//
//
//             ),
//            SizedBox(width: 8,),
//            Icon(Icons.handshake_rounded, color: Colors.deepPurple,),
//
//         SizedBox(height: 100,),
//
//         Container(
//           height: 100,
//           width: 100,
//           decoration: BoxDecoration(
//             color: Colors.blue,
//             borderRadius: BorderRadius.circular(24),
//             border: Border.all(
//               color: Colors.black87,
//               width: 2,
//               style: BorderStyle.solid
//             ),
//           ),
//
//
//           alignment: AlignmentDirectional.bottomCenter,
//           padding: EdgeInsetsDirectional.all(20),
//           child: Text('Hi',
//             style: TextStyle(
//                 color: Colors.red,
//                 fontSize: 24,
//                 fontStyle: FontStyle.italic
//             ),
//           ),
//         ),
//
//         Column(
//           children: [
//             Text('Today is Goal',
//               textAlign: TextAlign.start,
//
//               style: TextStyle(
//               fontSize: 22,
//               color: Colors.blueGrey,
//               fontWeight: FontWeight.w400,
//             ),
//             ),
//
//
//
//            SizedBox(height: 12,),
//         Text('Finish Text Widget Practice',
//         style: TextStyle(
//           fontSize: 20,
//           color: Colors.blueGrey,
//           fontWeight: FontWeight.w400
//         ),
//         ),
// ],
//         ),
//
//         ],
//       ),
//       ),
//       )


//
// ),
//
//
//     ],
// ),
//     );
//
//
//
//   }
// }


// import 'package:flutter/material.dart';
//
// void main() {
//   runApp(MyApp());
// }
//
// class MyApp extends StatelessWidget {
//   const MyApp({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return MaterialApp(debugShowCheckedModeBanner: false, home: HomeScreen());
//   }
// }
//
// List<String> names = [
//   'John',
//   'Alice',
//   'Bob',
//   'Eve',
//   'Charlie',
//   'David',
//   'Frank',
//   'Grace',
//   'Hannah',
//   'Ivy'
// ];
//
// class HomeScreen extends StatelessWidget {
//   const HomeScreen({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Scaffold(
//       appBar: AppBar(
//         backgroundColor: Colors.grey,
//         leading: Icon(Icons.arrow_back, color: Colors.deepPurple),
//         title: Text(
//           'Hello',
//           style: TextStyle(
//             color: Colors.cyan,
//             fontSize: 30,
//             fontWeight: FontWeight.w900,
//           ),
//         ),
//         actions: [Text('data'), SizedBox(width: 20), Icon(Icons.check_circle)],
//       ),
//
//       body: Column(
//         children: [
//           SizedBox(
//             height: 120,
//             child: ListView.separated(
//                 scrollDirection: Axis.horizontal,
//                 itemBuilder: (context, index) =>
//                     RowItemBuilder(name: names[index],),
//                 separatorBuilder: (context, index) => SizedBox(width: 20,),
//                 itemCount: names.length
//             ),
//           ),
//           SizedBox(height: 20,),
//
//           Expanded(
//               child: Row(
//                 children: [
//                   SizedBox(
//                       height: 120,
//                       child: ListView.separated(
//                           itemBuilder: (context, index) => ColumnItemBuilder(name:names[index],),
//                           separatorBuilder: (context ,index),
//                           itemCount: itemCount)
//                   )
//                 ],
//               )
//           )
//
//
//         ],
//       ),
//     );
//   }
// }
//
// class RowItemBuilder extends StatelessWidget {
//   const RowItemBuilder({super.key, required this.name});
//
//   final String name;
//
//   @override
//   Widget build(BuildContext context) {
//     return Column(
//       children: [
//         CircleAvatar(radius: 30, backgroundColor: Colors.blue),
//         SizedBox(height: 30),
//         Text(name),
//       ],
//     );
//   }
// }
//
// class ColumnItemBuilder extends StatelessWidget {
//   const ColumnItemBuilder({super.key});
//
//   @override
//   Widget build(BuildContext context) {
//     return Container(
//       decoration: BoxDecoration(
//         color: Colors.white,
//         borderRadius: BorderRadius.circular(20),
//         boxShadow: [
//           BoxShadow(
//             color: Colors.grey.withOpacity(0.5),
//             spreadRadius: 5,
//             blurRadius: 7,
//             offset: Offset(0, 3), // changes position of shadow
//           ),
//         ],
//       ),
//       padding: EdgeInsets.all(20),
//       margin: EdgeInsets.all(20),
//       child: Row(
//         children: [
//           CircleAvatar(radius: 30, backgroundColor: Colors.red,),
//           SizedBox(width: 20,),
//           Column(
//             crossAxisAlignment: CrossAxisAlignment.start,
//             children: [
//               Text('John Doe',
//                 style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),),
//               SizedBox(height: 10,),
//               Text('Hello, how are you?',
//                 style: TextStyle(fontSize: 16, color: Colors.grey),),
//             ],
//           ),
//         ],
//       ),
//     );
//   }
// }
//
//
//





import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:untitled12/features/auth/presentation/views/splash_views.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(360, 690),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          debugShowCheckedModeBanner: false,
          theme: ThemeData(
            fontFamily: 'Lexend_Deca',
          ),
          home: const SplashView(),
        );
      },
    );
  }
}
