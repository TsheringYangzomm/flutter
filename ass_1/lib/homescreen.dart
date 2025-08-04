import 'package:flutter/material.dart';

void main() => runApp(TreeProfileApp());

class TreeProfileApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Tree Profile',
      theme: ThemeData(fontFamily: 'Roboto'),
      home: TreeProfilePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class TreeProfilePage extends StatelessWidget {
  final List<String> photoUrls = [
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcTgoH2zvJVyThUfn3GWgFFKR1kteEpECJMyJmKJNacycu0SZsMhmUWlgMPO0zq4suMQUdk&usqp=CAU', // Replace with actual URLs
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQAtQbpvAXrPyfTN6hUVEPnUBaCAv36199Eh1fbPlJeRvoQfB4bqXAx0d9D1PqRTYJWzD0&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcSTdf7-woew3fcAoEsbMN5F2kZo83WwA6JKRHvyqzUHd9EYKNa4DaW9J8DoVnPoIaFm1_I&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQeEUhcmZmoHcfApdAL53hJRasKAS4CDgLK_NPy7le558ji5A_TcUDmMzRC3VAEmWfqTL4&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcRNVTdBjGaxU4l2sfc7gGQPzzY4rd0uIZHLTmrmOWdEHiYkUYaxGhpLFJWv39DiG41EE-w&usqp=CAU',
    'https://encrypted-tbn0.gstatic.com/images?q=tbn:ANd9GcQyN00E0Z9qxIjchVaKefZMn3u33E8hpgUuCmcyIEmg9o_4yUPTndLVFj1SmZBFoQwyqHQ&usqp=CAU',

    
   //static.vecteezy.com/system/resources/thumbnails/052/910/709/small_2x/a-close-up-view-of-a-corgi-dog-at-a-green-park-with-its-tongue-out-video.jpg',
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      body: CustomScrollView(
        slivers: [
          SliverToBoxAdapter(
            child: Container(
              padding: EdgeInsets.all(16),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [Colors.pinkAccent, Colors.deepPurpleAccent],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.only(
                  bottomLeft: Radius.circular(30),
                  bottomRight: Radius.circular(30),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SizedBox(height: 40),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Icon(Icons.menu, color: Colors.white),
                      Row(
                        children: [
                          Icon(Icons.notifications_none, color: Colors.white),
                          CircleAvatar(
                            backgroundColor: Colors.pink,
                            radius: 10,
                            child: Text('8', style: TextStyle(fontSize: 10, color: Colors.white)),
                          ),
                        ],
                      ),
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    children: [
                      CircleAvatar(
                        backgroundImage: NetworkImage('https://upload.wikimedia.org/wikipedia/commons/thumb/3/3a/Cat03.jpg/1025px-Cat03.jpg')
                      ),
                      SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text('Tshering Yangzom', style: TextStyle(color: Colors.white, fontSize: 16)),
                            Text('yangzo@gmail', style: TextStyle(color: Colors.white70)),
                          ],
                        ),
                      ),
                      ElevatedButton(
                        onPressed: () {},
                        child: Text('Follow'),
                        style: ElevatedButton.styleFrom(
                          foregroundColor: Colors.black,
                          backgroundColor: Colors.white,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                        ),
                      )
                    ],
                  ),
                  SizedBox(height: 20),
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                    children: [
                      _buildStat('0', 'Follow'),
                      _buildStat('6', 'Posts'),
                      _buildStat('1.2K', 'Followers'),
                    ],
                  ),
                ],
              ),
            ),
          ),
          SliverToBoxAdapter(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: Text('Photos', style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold)),
            ),
          ),
          SliverPadding(
            padding: EdgeInsets.symmetric(horizontal: 16),
            sliver: SliverGrid(
              delegate: SliverChildBuilderDelegate(
                (context, index) {
                  return ClipRRect(
                    borderRadius: BorderRadius.circular(10),
                    child: Image.network(
                      photoUrls[index],
                      fit: BoxFit.cover,
                    ),
                  );
                },
                childCount: photoUrls.length,
              ),
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: 12,
                crossAxisSpacing: 12,
                childAspectRatio: 1,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStat(String count, String label) {
    return Column(
      children: [
        Text(count, style: TextStyle(color: Colors.white, fontSize: 16, fontWeight: FontWeight.bold)),
        Text(label, style: TextStyle(color: Colors.white70)),
      ],
    );
  }
}