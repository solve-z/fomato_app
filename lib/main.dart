import 'package:flutter/material.dart';
import 'dart:async';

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
  Timer? _timer;

  void _startTimer() {
    if (_isRunning) {
      return; // 이미 실행 중이면 무시
    }

    setState(() {
      _isRunning = true;
    });

    // 1초마다 실행되는 타이머 생성
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
        } else {
          _stopTimer();
          _showCompletionDialog();
        }
      });
    });
  }

  void _stopTimer() {
    _timer?.cancel(); // 타이머 정지
    setState(() {
      _isRunning = false;
    });
  }

  void _resetTimer() {
    _stopTimer(); // 타이머 정지 먼저
    setState(() {
      _seconds = 60; // 초기값으로 리셋
    });
  }

  void _showCompletionDialog() {
    showDialog(
      context: context,
      barrierDismissible: false, // 바깥 터치로 닫기 방지
      builder:
          (context) => AlertDialog(
            title: Text('🎉 완료!'),
            content: Text('1분 집중을 완료했습니다!'),
            actions: [
              TextButton(
                onPressed: () {
                  Navigator.pop(context);
                  _resetTimer();
                },
                child: Text('확인'),
              ),
            ],
          ),
    );
  }

  //위젯이 사라질 때 타이머 정리
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String displayTime =
        '${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}';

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
            // 타이머 표시 (MM:SS 형식)
            Text(
              displayTime,
              style: TextStyle(
                fontSize: 64,
                fontWeight: FontWeight.bold,
                color: _seconds <= 10 ? Colors.red : Colors.green[800],
              ),
            ),
            SizedBox(height: 30),

            // 시작/정지 버튼
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _isRunning ? _stopTimer : _startTimer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.green,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: Text(_isRunning ? '정지' : '시작'),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _resetTimer,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                  child: Text('리셋'),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
