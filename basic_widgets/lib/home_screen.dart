import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.blue[200],
      appBar: AppBar(
        leading: IconButton(
          onPressed: () {
            print('press menu.');
          },
          icon: Icon(Icons.menu, color: Colors.black, size: 50,),
        ),
        title: Center(child: Text('My profile'),),
        actions: [
          Icon(Icons.search, size: 50,),
          SizedBox(width: 15,),
          Icon(Icons.add_a_photo, size: 50,),
          SizedBox(width: 10,),
        ],
      ),
      body: Column(
        children: [
          Center(
            child: Text('Welcome to my app.', style: TextStyle(
              fontSize: 40,
              fontWeight: FontWeight.w600,
            ),),
          ),

          //Image from url
          Image.network('https://images.unsplash.com/photo-1434030216411-0b793f4b4173?q=80&w=1170&auto=format&fit=crop&ixlib=rb-4.1.0&ixid=M3wxMjA3fDB8MHxwaG90by1wYWdlfHx8fGVufDB8fHx8fA%3D%3D'),
        //Image from static folder

      Image.asset('assets/images/profile.jpg', width:300, height:300,)
        ],
      ),
bottomNavigationBar: BottomNavigationBar(
  items: const<BottomNavigationBarItem>[

    BottomNavigationBarItem(icon: Icon(Icons.home), label: 'Home'),
    BottomNavigationBarItem(icon: Icon(Icons.search), label:'Search'),
    BottomNavigationBarItem(icon: Icon(Icons.person), label:'Setting'),
  ],
  ),
  );
  }
}