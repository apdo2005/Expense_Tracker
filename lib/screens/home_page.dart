import 'package:flutter/material.dart';
import 'package:gaybi/screens/Add_page.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  double x = 150.0;
  double y = 450.0;

  @override@override
Widget build(BuildContext context) {
  return Scaffold(
      body :
          Container(
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF6DD5FA), Color(0xFF2980B9)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
      ),
      child: Stack(
        children: [
          CustomScrollView(
            slivers: [
               SliverAppBar(
                backgroundColor: Colors.blue,
                // الارتفاع الكامل للشريط عندما تكون الشاشة في الأعلى
                expandedHeight: 160.0,
                // يبقى جزء صغير من الشريط ظاهرًا في الأعلى عند التمرير
                pinned: true,
                // يظهر الشريط بمجرد البدء في التمرير لأعلى
                floating: true,
                // يكمل الشريط حركته للظهور أو الاختفاء بالكامل
                snap: true,
                // نحافظ على نفس الشكل المنحني
                shape: CustomShapeBorder(),
                // هذا الجزء يحتوي على المحتوى الذي سيختفي تدريجيًا
                flexibleSpace: FlexibleSpaceBar(
                
                 ),
                 bottom:PreferredSize(preferredSize: Size.fromHeight(0), child:  Column(
                  children: [
                    Text('Gaybi',style: TextStyle(fontSize: 30,fontWeight: FontWeight.bold),),
                    SizedBox(height: 10,),
                    Text('2000 Egp\$',style: TextStyle(fontSize: 35,fontWeight: FontWeight.bold),),
                  ],
                 ))  ,
              ),

              // 5. هذا السطر ضروري لإضافة مسافة ومنع القائمة من البدء تحت الشريط
              const SliverToBoxAdapter(
                child: SizedBox(height: 50),
              ),
              SliverList(
                delegate: SliverChildBuilderDelegate(
                  (context, index) {
                    return Card(
                      child: ListTile(
                        contentPadding: const EdgeInsets.all(7),
                        title: Text('Item $index'),
                      ),
                    );
                  },
                  childCount: 30,
                ),
              ),
            ],
          ),
          Positioned(
            left: x,
            top: y,
            child: GestureDetector(
              onPanUpdate: (details) {
                setState(() {
                  x += details.delta.dx;
                  y += details.delta.dy;
                });
              },
              child: GestureDetector(
                onTap: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) =>   AddPage(),
                    ),
                  );
                },
                child: Container(
                  width: 80,
                  height: 80,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withOpacity(0.4),
                        spreadRadius: 3,
                        blurRadius: 15,
                        offset: const Offset(0, 5),
                      ),
                    ],
                    gradient: const LinearGradient(
                      colors: [Color(0xFFFF5F6D), Color(0xFFFFC371)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                  child: FloatingActionButton(
                    onPressed: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (context) =>   AddPage(),
                        ),
                      );
                    },
                    backgroundColor: Colors.transparent,
                    elevation: 0,
                    child: const Icon(
                      Icons.add,
                      color: Colors.white,
                      size: 35,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    ),
 
        
    
    );
}
}

class AppBarClipper extends CustomClipper<Path> {
  @override
  Path getClip(Size size) {
    var path = Path();
    path.lineTo(0, size.height - 40);
    path.quadraticBezierTo(
        size.width / 2, size.height, size.width, size.height - 40);
    path.lineTo(size.width, 0);
    path.close();
    return path;
  }

  @override
  bool shouldReclip(CustomClipper<Path> oldClipper) => false;
}
class CustomShapeBorder extends ContinuousRectangleBorder {
  @override
  Path getOuterPath(Rect rect, {TextDirection ? textDirection}) {

    final double innerCircleRadius = 150.0;

    Path path = Path();
    path.lineTo(0, rect.height);
    path.quadraticBezierTo(rect.width / 2 - (innerCircleRadius / 2) - 30, rect.height + 15, rect.width / 2 - 75, rect.height + 50);
    path.cubicTo(
        rect.width / 2 - 40, rect.height + innerCircleRadius - 40,
        rect.width / 2 + 40, rect.height + innerCircleRadius - 40,
        rect.width / 2 + 75, rect.height + 50
    );
    path.quadraticBezierTo(rect.width / 2 + (innerCircleRadius / 2) + 30, rect.height + 15, rect.width, rect.height);
    path.lineTo(rect.width, 0.0);
    path.close();

    return path;
  }
}
