import 'package:flutter/material.dart';

void main() {
  runApp(DroneControllerApp());
}

class DroneControllerApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData.dark(),
      home: MainControlScreen(),
    );
  }
}

class MainControlScreen extends StatefulWidget {
  @override
  _MainControlScreenState createState() => _MainControlScreenState();
}

class _MainControlScreenState extends State<MainControlScreen> {

  double leftX = 0.0;
  double leftY = 0.0;
  double rightX = 0.0;
  double rightY = 0.0;

  // حالة التطبيق
  bool isConnected = false;
  double batteryLevel = 0.75;
  double altitude = 25.5;
  double speed = 15.3;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Color(0xFF0A0E21),
      body: SafeArea(
        child: Column(
          children: [
            // شريط الحالة العلوي
            _buildTopBar(),

            // منطقة العنوان
            _buildHeader(),

            // منطقة الجويستيك
            Expanded(
              child: _buildJoystickArea(),
            ),

            // أزرار التحكم
            _buildControlButtons(),

            // مؤشرات البيانات
            _buildDataPanel(),
          ],
        ),
      ),
    );
  }

  // 1. شريط الحالة العلوي
  Widget _buildTopBar() {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [Color(0xFF1D1F33), Color(0xFF101427)],
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          // حالة الاتصال
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            decoration: BoxDecoration(
              color: isConnected ? Colors.green.withOpacity(0.2) : Colors.red.withOpacity(0.2),
              borderRadius: BorderRadius.circular(20),
              border: Border.all(
                color: isConnected ? Colors.green : Colors.red,
                width: 1,
              ),
            ),
            child: Row(
              children: [
                Icon(
                  isConnected ? Icons.wifi : Icons.wifi_off,
                  color: isConnected ? Colors.green : Colors.red,
                  size: 16,
                ),
                SizedBox(width: 5),
                Text(
                  isConnected ? "CONNECTED" : "DISCONNECTED",
                  style: TextStyle(
                    color: isConnected ? Colors.green : Colors.red,
                    fontSize: 12,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),

          // البطارية
          Container(
            padding: EdgeInsets.symmetric(horizontal: 15, vertical: 5),
            decoration: BoxDecoration(
              color: Color(0xFF2A2D3E),
              borderRadius: BorderRadius.circular(20),
            ),
            child: Row(
              children: [
                Icon(
                  Icons.battery_full,
                  color: _getBatteryColor(batteryLevel),
                  size: 20,
                ),
                SizedBox(width: 5),
                Text(
                  "${(batteryLevel * 100).toInt()}%",
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 14,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  // 2. العنوان
  Widget _buildHeader() {
    return Padding(
      padding: EdgeInsets.all(20),
      child: Column(
        children: [
          Text(
            "DRONE CONTROLLER",
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
              color: Colors.white,
              letterSpacing: 1.5,
            ),
          ),
          SizedBox(height: 5),
          Text(
            "Professional Flight Control System",
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[400],
              letterSpacing: 1.2,
            ),
          ),
        ],
      ),
    );
  }

  // 3. منطقة الجويستيك
  Widget _buildJoystickArea() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        // الجويستيك الأيسر
        _buildJoystick(
          title: "THROTTLE & YAW",
          color: Colors.blue,
          xValue: leftX,
          yValue: leftY,
          onPanUpdate: (details) {
            setState(() {
              leftX = details.localPosition.dx - 70;
              leftY = details.localPosition.dy - 70;
            });
          },
          onPanEnd: (details) {
            setState(() {
              leftX = 0;
              leftY = 0;
            });
          },
        ),

        // الجويستيك الأيمن
        _buildJoystick(
          title: "ROLL & PITCH",
          color: Colors.green,
          xValue: rightX,
          yValue: rightY,
          onPanUpdate: (details) {
            setState(() {
              rightX = details.localPosition.dx - 70;
              rightY = details.localPosition.dy - 70;
            });
          },
          onPanEnd: (details) {
            setState(() {
              rightX = 0;
              rightY = 0;
            });
          },
        ),
      ],
    );
  }

  // دالة بناء جويستيك
  Widget _buildJoystick({
    required String title,
    required Color color,
    required double xValue,
    required double yValue,
    required Function(DragUpdateDetails) onPanUpdate,
    required Function(DragEndDetails) onPanEnd,
  }) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          title,
          style: TextStyle(
            color: color.withOpacity(0.8),
            fontSize: 12,
            fontWeight: FontWeight.bold,
          ),
        ),
        SizedBox(height: 15),

        // دائرة الجويستيك
        GestureDetector(
          onPanUpdate: onPanUpdate,
          onPanEnd: onPanEnd,
          child: Container(
            width: 140,
            height: 140,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: RadialGradient(
                colors: [
                  color.withOpacity(0.3),
                  color.withOpacity(0.6),
                ],
              ),
              border: Border.all(
                color: color,
                width: 2,
              ),
              boxShadow: [
                BoxShadow(
                  color: color.withOpacity(0.3),
                  blurRadius: 20,
                  spreadRadius: 5,
                ),
              ],
            ),
            child: Stack(
              children: [
                // خطوط التقاطع
                Center(
                  child: Container(
                    width: 130,
                    height: 2,
                    color: color.withOpacity(0.3),
                  ),
                ),
                Center(
                  child: Container(
                    width: 2,
                    height: 130,
                    color: color.withOpacity(0.3),
                  ),
                ),

                // نقطة التحكم
                Positioned(
                  left: 70 + xValue.clamp(-50.0, 50.0),
                  top: 70 + yValue.clamp(-50.0, 50.0),
                  child: Container(
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: color,
                      boxShadow: [
                        BoxShadow(
                          color: color.withOpacity(0.8),
                          blurRadius: 10,
                          spreadRadius: 3,
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),

        SizedBox(height: 15),

        Container(
          padding: EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(10),
            border: Border.all(color: color.withOpacity(0.3)),
          ),
          child: Column(
            children: [
              Text(
                "X: ${xValue.toStringAsFixed(1)}",
                style: TextStyle(
                  color: color.withOpacity(0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
              SizedBox(height: 4),
              Text(
                "Y: ${yValue.toStringAsFixed(1)}",
                style: TextStyle(
                  color: color.withOpacity(0.8),
                  fontSize: 12,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  // 4. أزرار التحكم
  Widget _buildControlButtons() {
    return Container(
      margin: EdgeInsets.all(20),
      padding: EdgeInsets.symmetric(vertical: 15),
      decoration: BoxDecoration(
        color: Color(0xFF1D1F33),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.5),
            blurRadius: 10,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceEvenly,
        children: [
          // زر الإقلاع
          _buildControlButton(
            icon: Icons.flight_takeoff,
            label: "TAKEOFF",
            color: Colors.green,
          ),

          // زر الهبوط
          _buildControlButton(
            icon: Icons.flight_land,
            label: "LAND",
            color: Colors.amber,
          ),

          // زر الطوارئ
          _buildControlButton(
            icon: Icons.emergency,
            label: "STOP",
            color: Colors.red,
          ),

          // زر القفل
          _buildControlButton(
            icon: Icons.lock,
            label: "HOLD",
            color: Colors.purple,
          ),
        ],
      ),
    );
  }

  // 5. لوحة البيانات
  Widget _buildDataPanel() {
    return Container(
      margin: EdgeInsets.fromLTRB(20, 0, 20, 20),
      padding: EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: [
            Color(0xFF1D1F33),
            Color(0xFF25273C),
          ],
        ),
        borderRadius: BorderRadius.circular(20),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.3),
            blurRadius: 15,
            offset: Offset(0, 5),
          ),
        ],
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          // مؤشر الارتفاع
          _buildDataCard(
            icon: Icons.height,
            title: "ALTITUDE",
            value: "${altitude.toStringAsFixed(1)} m",
            color: Colors.cyan,
            progress: altitude / 100,
          ),

          // مؤشر السرعة
          _buildDataCard(
            icon: Icons.speed,
            title: "SPEED",
            value: "${speed.toStringAsFixed(1)} km/h",
            color: Colors.orange,
            progress: speed / 50,
          ),

          // مؤشر الإشارة
          _buildDataCard(
            icon: Icons.signal_cellular_alt,
            title: "SIGNAL",
            value: "92%",
            color: Colors.green,
            progress: 0.92,
          ),

          // مؤشر الأقمار الصناعية
          _buildDataCard(
            icon: Icons.satellite_alt,
            title: "SAT",
            value: "12",
            color: Colors.purple,
            progress: 1.0,
          ),
        ],
      ),
    );
  }

  // دالة بناء زر تحكم
  Widget _buildControlButton({
    required IconData icon,
    required String label,
    required Color color,
  }) {
    return Column(
      children: [
        Container(
          width: 60,
          height: 60,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            gradient: LinearGradient(
              colors: [
                color.withOpacity(0.8),
                color.withOpacity(0.4),
              ],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            boxShadow: [
              BoxShadow(
                color: color.withOpacity(0.3),
                blurRadius: 10,
                spreadRadius: 2,
              ),
            ],
          ),
          child: Icon(
            icon,
            color: Colors.white,
            size: 30,
          ),
        ),
        SizedBox(height: 8),
        Text(
          label,
          style: TextStyle(
            color: Colors.grey[400],
            fontSize: 11,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  // دالة بناء بطاقة بيانات
  Widget _buildDataCard({
    required IconData icon,
    required String title,
    required String value,
    required Color color,
    required double progress,
  }) {
    return Container(
      width: 70,
      child: Column(
        children: [
          // أيقونة
          Container(
            width: 50,
            height: 50,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: color.withOpacity(0.1),
              border: Border.all(color: color.withOpacity(0.3)),
            ),
            child: Icon(
              icon,
              color: color,
              size: 24,
            ),
          ),
          SizedBox(height: 10),

          // العنوان
          Text(
            title,
            style: TextStyle(
              color: Colors.grey[400],
              fontSize: 10,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 5),

          // القيمة
          Text(
            value,
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 10),

          // شريط التقدم
          Container(
            height: 4,
            width: 60,
            decoration: BoxDecoration(
              color: Colors.grey[800],
              borderRadius: BorderRadius.circular(2),
            ),
            child: Row(
              children: [
                Expanded(
                  flex: (progress * 100).toInt(),
                  child: Container(
                    decoration: BoxDecoration(
                      color: color,
                      borderRadius: BorderRadius.circular(2),
                    ),
                  ),
                ),
                Expanded(
                  flex: 100 - (progress * 100).toInt(),
                  child: SizedBox(),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }


  Color _getBatteryColor(double level) {
    if (level > 0.6) return Colors.green;
    if (level > 0.3) return Colors.amber;
    return Colors.red;
  }
}