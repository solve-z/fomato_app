import 'package:flutter/material.dart';

void main() {
  runApp(Fomato());
}

class Fomato extends StatelessWidget {
  const Fomato({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fomato 타이머',
      theme: ThemeData(),
      home: TimerScreen(),
    );
  }
}

class TimerScreen extends StatefulWidget {
  const TimerScreen({super.key});

  @override
  State<TimerScreen> createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int _seconds = 60;
  bool _isRunning = false;

  void _startTimer() {
    setState(() {
      _isRunning = true;
    });
  }

  void _stopTimer() {
    setState(() {
      _isRunning = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('Fomato 타이머'),
        backgroundColor: Colors.green,
        centerTitle: true,
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 타이머 표시
            Text(
              '$_seconds초',
              style: TextStyle(
                fontSize: 48,
                fontWeight: FontWeight.bold,
                color: Colors.green[800],
              ),
            ),
            SizedBox(height: 30),

            // 시작/정지 버튼
            ElevatedButton(
              onPressed: _isRunning ? _stopTimer : _startTimer,
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                _isRunning ? '정지' : '시작',
                style: TextStyle(fontSize: 18),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
