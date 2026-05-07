
import 'package:flutter/material.dart';

void main() {
  runApp( MyApp());
}

class MyApp extends StatefulWidget {
   const MyApp({super.key});

  @override
  State<MyApp> createState() => _MyAppState();
}

class _MyAppState extends State<MyApp> {

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home:   FirstPage(),
    );
  }
}

class FirstPage extends StatefulWidget {
    FirstPage({super.key});

  @override
  State<FirstPage> createState() => _FirstPageState();
}

class _FirstPageState extends State<FirstPage> {
  int indexno = 0;
  bool isClicked = false;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
        appBar: AppBar(
          title: const Center(child: Text("Ashman's App")),
        ),
        body:  Center
        (
          child: indexno == 0 ? Container
          (
            width: double.infinity,
            height: double.infinity,
            color: const Color.fromARGB(255, 227, 231, 235),
            
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.center,
              children: [
                ElevatedButton
                (
                  style: ElevatedButton.styleFrom
                  (
                    foregroundColor: Colors.blueAccent,
                    backgroundColor: Colors.white,
                  ),
                  onPressed: ()
                  {
                    
                   Navigator.of(context).push(MaterialPageRoute(builder: (BuildContext context)
                   {
                    return const SecondPage();
                   }));
                  },
                   child: Text("Click")
                ),
              ],
            ),
          )
          : GestureDetector(
            onTap: () {
              setState(() {
                isClicked = !isClicked;
              });
            },
            child: isClicked == true ? Image.asset("images/Signalis.png") : Image.asset("images/Ultrakill.jpg"),
            ),
        ),
        bottomNavigationBar: BottomNavigationBar
        (items:const 
          [
            BottomNavigationBarItem(
              label: "Home",
              icon: Icon(
                Icons.home,
                size: 24.0,
                semanticLabel: "Its a home button",
                )),
            BottomNavigationBarItem(
              label: "Sharp",
              icon: Icon(Icons.adjust_sharp))
          ],
          currentIndex: indexno,
          onTap: (index)
          {
            setState(() 
            {
              indexno = index;
            });
          }, 
        ),
      );
  }
}

class SecondPage extends StatelessWidget {
  const SecondPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Second Page"),
      ),
    );
  }
}

