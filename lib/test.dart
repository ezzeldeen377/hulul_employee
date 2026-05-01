import 'package:flutter/material.dart';

void main() => runApp(MaterialApp(home: TabExample()));

class TabExample extends StatefulWidget {
  @override
  State<TabExample> createState() => _TabExampleState();
}

class _TabExampleState extends State<TabExample> {
  int selectedIndex = 0;

  final List<String> tabs = ['Client Info', 'Task Info', 'Employee Info'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFFF7F9FB), // light background
      body: SafeArea(
        child: Column(
          children: [
            const SizedBox(height: 20),

            // Custom tab header
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child:Row(
  children: List.generate(tabs.length, (index) {
    final isSelected = index == selectedIndex;

    final tabText = Center(
      child: Text(
        tabs[index],
        style: TextStyle(
          color: isSelected ? Colors.white : Colors.grey,
          fontWeight: FontWeight.bold,
        ),
      ),
    );

    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => selectedIndex = index),
        child: isSelected
            ? CustomPaint(
                painter: RPSCustomPainter(),
                size: Size(599, 50),
                child: Container(
                  height: 50,
                  alignment: Alignment.center,
                  child: tabText,
                ),
              )
            : Container(
                height: 50,
                alignment: Alignment.center,
                child: tabText,
              ),
      ),
    );
  }),
),


            ),
SizedBox(height: 10,),
            // Content box (connected to selected tab)
            Container(
              margin: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.transparent,
                borderRadius: BorderRadius.vertical(
                  bottom: Radius.circular(20),
                ),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black12,
                    blurRadius: 6,
                    offset: Offset(0, 2),
                  ),
                ],
              ),
              width: double.infinity,
              height: 300,
              padding: EdgeInsets.all(20),
              child: _buildTabContent(selectedIndex),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildTabContent(int index) {
    switch (index) {
      case 0:
        return Text("Client Information");
      case 1:
        return Text("Task Information");
      case 2:
        return Text("Employee Information");
      default:
        return Text("Unknown");
    }
  }
}
class RPSCustomPainter extends CustomPainter{
  
  @override
  void paint(Canvas canvas, Size size) {
    
    

  // Layer 1
  
  Paint paint_fill_0 = Paint()
      ..color = const Color.fromARGB(255, 194, 22, 22)
      ..style = PaintingStyle.fill
      ..strokeWidth = size.width*0.00
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.miter;
     
         
    Path path_0 = Path();
    path_0.moveTo(size.width*0.1250000,size.height*0.3571429);
    path_0.quadraticBezierTo(size.width*0.1666667,size.height*0.3307143,size.width*0.1666667,size.height*0.2857143);
    path_0.cubicTo(size.width*0.1666667,size.height*0.2500000,size.width*0.1666667,size.height*0.1785714,size.width*0.1666667,size.height*0.1428571);
    path_0.cubicTo(size.width*0.1675000,size.height*0.0985714,size.width*0.1904167,size.height*0.0721429,size.width*0.2083333,size.height*0.0714286);
    path_0.cubicTo(size.width*0.2708333,size.height*0.0714286,size.width*0.3958333,size.height*0.0714286,size.width*0.4583333,size.height*0.0714286);
    path_0.cubicTo(size.width*0.4754167,size.height*0.0721429,size.width*0.5000000,size.height*0.1028571,size.width*0.5000000,size.height*0.1428571);
    path_0.cubicTo(size.width*0.5000000,size.height*0.1785714,size.width*0.5000000,size.height*0.2500000,size.width*0.5000000,size.height*0.2857143);
    path_0.quadraticBezierTo(size.width*0.4995833,size.height*0.3250000,size.width*0.5416667,size.height*0.3571429);

    canvas.drawPath(path_0, paint_fill_0);
  

  // Layer 1
  
  Paint paint_stroke_0 = Paint()
      ..color = const Color.fromARGB(255, 33, 150, 243)
      ..style = PaintingStyle.stroke
      ..strokeWidth = size.width*0.00
      ..strokeCap = StrokeCap.butt
      ..strokeJoin = StrokeJoin.miter;
     
         
    
    canvas.drawPath(path_0, paint_stroke_0);
  
    
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) {
    return true;
  }
  
}
