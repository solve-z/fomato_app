# 🍅 Fomato 앱 단계별 학습 가이드

## 🎯 학습 목표
간단한 코드부터 시작해서 단계별로 확장하며 Flutter와 상태관리를 체계적으로 학습합니다.

---

## 🚀 Phase 1: 초간단 타이머 앱 (1-2일)

### 🎯 학습 포인트
- StatefulWidget vs StatelessWidget 차이점
- setState()를 통한 화면 업데이트
- 기본 위젯들(Column, Text, ElevatedButton) 사용법

### 📝 Step 1-1: 기본 구조 만들기

새 프로젝트를 만들고 `lib/main.dart`를 다음과 같이 수정:

```dart
import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fomato 학습',
      theme: ThemeData(primarySwatch: Colors.green),
      home: TimerScreen(),
    );
  }
}

class TimerScreen extends StatefulWidget {
  @override
  _TimerScreenState createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int _seconds = 60; // 1분부터 시작
  bool _isRunning = false;
  
  void _startTimer() {
    setState(() {
      _isRunning = true;
    });
    print('타이머 시작!'); // 콘솔에서 확인
  }
  
  void _stopTimer() {
    setState(() {
      _isRunning = false;
    });
    print('타이머 정지!'); // 콘솔에서 확인
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('나의 첫 타이머'),
        backgroundColor: Colors.green,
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
              child: Text(
                _isRunning ? '정지' : '시작',
                style: TextStyle(fontSize: 18),
              ),
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.green,
                foregroundColor: Colors.white,
                padding: EdgeInsets.symmetric(horizontal: 40, vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
```

### ✅ 테스트 해보기
1. `flutter run` 실행
2. 시작/정지 버튼 눌러보기
3. 콘솔에서 print 메시지 확인하기
4. Hot Reload (r 키) 사용해보기

### 💡 이해해야 할 개념
- **StatefulWidget**: 상태가 변할 수 있는 위젯
- **setState()**: 화면을 다시 그려달라고 요청
- **build()**: 화면 구성을 리턴하는 함수
- **MainAxisAlignment.center**: 세로 방향 가운데 정렬

---

## 🔥 Phase 2: 실제 타이머 동작 구현 (3-4일)

### 🎯 학습 포인트
- Timer 클래스 사용법
- 비동기 프로그래밍 기초 (Stream, Future)
- dispose() 생명주기 관리

### 📝 Step 2-1: Timer 클래스로 실제 카운트다운

`_TimerScreenState` 클래스를 다음과 같이 수정:

```dart
import 'dart:async'; // Timer 사용을 위해 추가

class _TimerScreenState extends State<TimerScreen> {
  int _seconds = 60;
  bool _isRunning = false;
  Timer? _timer; // Timer 객체
  
  void _startTimer() {
    setState(() {
      _isRunning = true;
    });
    
    // 1초마다 실행되는 타이머 생성
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
        } else {
          // 시간이 끝나면 타이머 자동 정지
          _stopTimer();
          _showCompletionDialog(); // 완료 알림
        }
      });
    });
  }
  
  void _stopTimer() {
    setState(() {
      _isRunning = false;
    });
    _timer?.cancel(); // 타이머 정지
  }
  
  void _resetTimer() {
    _stopTimer();
    setState(() {
      _seconds = 60; // 초기값으로 리셋
    });
  }
  
  void _showCompletionDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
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
  
  // 위젯이 사라질 때 타이머 정리
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    String displayTime = '${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}';
    
    return Scaffold(
      appBar: AppBar(
        title: Text('나의 첫 타이머'),
        backgroundColor: Colors.green,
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
            
            // 버튼들
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _isRunning ? _stopTimer : _startTimer,
                  child: Text(_isRunning ? '정지' : '시작'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isRunning ? Colors.red : Colors.green,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _resetTimer,
                  child: Text('리셋'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
```

### ✅ 테스트 해보기
1. 타이머가 실제로 카운트다운 되는지 확인
2. 시작/정지/리셋 버튼 동작 확인
3. 시간이 끝나면 알림창이 뜨는지 확인
4. 10초 이하일 때 빨간색으로 변하는지 확인

### 💡 새로운 개념들
- **Timer.periodic**: 일정 간격으로 반복 실행
- **dispose()**: 위젯이 제거될 때 리소스 정리
- **showDialog**: 팝업 창 표시
- **String formatting**: 시간을 MM:SS 형식으로 표시

---

## 🍅 Phase 3: 25분 뽀모도로 타이머로 확장 (5-6일)

### 🎯 학습 포인트
- 여러 타이머 모드 (집중/휴식/긴휴식) 관리
- enum 사용법
- 상태에 따른 UI 변화

### 📝 Step 3-1: 타이머 모드 추가

```dart
// 타이머 모드 정의
enum TimerMode { focus, shortBreak, longBreak }

class _TimerScreenState extends State<TimerScreen> {
  TimerMode _currentMode = TimerMode.focus;
  int _seconds = 25 * 60; // 25분 = 1500초
  bool _isRunning = false;
  Timer? _timer;
  int _completedSessions = 0; // 완료한 세션 수
  
  // 모드별 시간 설정
  int get _initialTime {
    switch (_currentMode) {
      case TimerMode.focus:
        return 25 * 60; // 25분
      case TimerMode.shortBreak:
        return 5 * 60;  // 5분
      case TimerMode.longBreak:
        return 15 * 60; // 15분
    }
  }
  
  // 모드별 제목
  String get _modeTitle {
    switch (_currentMode) {
      case TimerMode.focus:
        return '🍅 집중 시간';
      case TimerMode.shortBreak:
        return '☕ 짧은 휴식';
      case TimerMode.longBreak:
        return '🛋️ 긴 휴식';
    }
  }
  
  // 모드별 색상
  Color get _modeColor {
    switch (_currentMode) {
      case TimerMode.focus:
        return Colors.green;
      case TimerMode.shortBreak:
        return Colors.blue;
      case TimerMode.longBreak:
        return Colors.purple;
    }
  }
  
  void _startTimer() {
    setState(() {
      _isRunning = true;
    });
    
    _timer = Timer.periodic(Duration(seconds: 1), (timer) {
      setState(() {
        if (_seconds > 0) {
          _seconds--;
        } else {
          _onTimerComplete();
        }
      });
    });
  }
  
  void _onTimerComplete() {
    _stopTimer();
    
    if (_currentMode == TimerMode.focus) {
      _completedSessions++;
      // 4번 집중 완료 후 긴 휴식, 아니면 짧은 휴식
      _switchMode(_completedSessions % 4 == 0 ? 
        TimerMode.longBreak : TimerMode.shortBreak);
    } else {
      // 휴식 완료 후 집중으로 전환
      _switchMode(TimerMode.focus);
    }
    
    _showCompletionDialog();
  }
  
  void _switchMode(TimerMode newMode) {
    setState(() {
      _currentMode = newMode;
      _seconds = _initialTime;
    });
  }
  
  void _resetTimer() {
    _stopTimer();
    setState(() {
      _seconds = _initialTime;
    });
  }
  
  // 나머지 메서드들은 동일...
  
  @override
  Widget build(BuildContext context) {
    String displayTime = '${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}';
    
    return Scaffold(
      appBar: AppBar(
        title: Text(_modeTitle),
        backgroundColor: _modeColor,
        centerTitle: true,
      ),
      backgroundColor: _modeColor.withOpacity(0.1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 완료된 세션 표시
            Text(
              '완료한 집중: $_completedSessions번',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            SizedBox(height: 20),
            
            // 타이머 표시
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: _modeColor.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  displayTime,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: _modeColor,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 40),
            
            // 버튼들
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: _isRunning ? _stopTimer : _startTimer,
                  child: Text(_isRunning ? '정지' : '시작'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: _isRunning ? Colors.red : _modeColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: _resetTimer,
                  child: Text('리셋'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 30),
            
            // 모드 전환 버튼들
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                _buildModeButton(TimerMode.focus, '집중'),
                SizedBox(width: 10),
                _buildModeButton(TimerMode.shortBreak, '짧은휴식'),
                SizedBox(width: 10),
                _buildModeButton(TimerMode.longBreak, '긴휴식'),
              ],
            ),
          ],
        ),
      ),
    );
  }
  
  Widget _buildModeButton(TimerMode mode, String label) {
    bool isSelected = _currentMode == mode;
    return ElevatedButton(
      onPressed: _isRunning ? null : () => _switchMode(mode),
      child: Text(label),
      style: ElevatedButton.styleFrom(
        backgroundColor: isSelected ? _modeColor : Colors.grey[300],
        foregroundColor: isSelected ? Colors.white : Colors.black,
        padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
      ),
    );
  }
}
```

### ✅ 테스트 해보기
1. 25분 집중 → 5분 휴식 → 25분 집중... 순서로 전환되는지 확인
2. 4번째 집중 완료 후 15분 긴 휴식이 오는지 확인
3. 모드별로 색상이 바뀌는지 확인
4. 완료된 세션 수가 올바르게 카운트되는지 확인

### 💡 새로운 개념들
- **enum**: 정해진 값들 중에서만 선택 가능한 타입
- **getter**: `get` 키워드로 만든 읽기 전용 속성
- **Container + BoxDecoration**: 원형 타이머 디자인
- **조건부 UI**: 모드에 따라 색상과 텍스트가 바뀜

---

## 🎨 Phase 4: 상태 관리 도입 (Riverpod) (7-9일)

### 🎯 학습 포인트
- 상태 관리의 필요성 이해
- Riverpod 기본 사용법
- Provider와 Consumer 패턴

### 📝 Step 4-1: Riverpod 패키지 추가

`pubspec.yaml`에 의존성 추가:

```yaml
dependencies:
  flutter:
    sdk: flutter
  flutter_riverpod: ^2.4.9
```

터미널에서 실행:
```bash
flutter pub get
```

### 📝 Step 4-2: 타이머 상태를 Provider로 분리

새로운 파일들을 만들어보겠습니다:

`lib/models/timer_state.dart`:
```dart
enum TimerMode { focus, shortBreak, longBreak }

class TimerState {
  final TimerMode currentMode;
  final int seconds;
  final bool isRunning;
  final int completedSessions;
  
  const TimerState({
    required this.currentMode,
    required this.seconds,
    required this.isRunning,
    required this.completedSessions,
  });
  
  // 모드별 초기 시간
  int get initialTime {
    switch (currentMode) {
      case TimerMode.focus:
        return 25 * 60;
      case TimerMode.shortBreak:
        return 5 * 60;
      case TimerMode.longBreak:
        return 15 * 60;
    }
  }
  
  // 모드별 제목
  String get modeTitle {
    switch (currentMode) {
      case TimerMode.focus:
        return '🍅 집중 시간';
      case TimerMode.shortBreak:
        return '☕ 짧은 휴식';
      case TimerMode.longBreak:
        return '🛋️ 긴 휴식';
    }
  }
  
  // TimerState 복사본 생성 (일부만 변경)
  TimerState copyWith({
    TimerMode? currentMode,
    int? seconds,
    bool? isRunning,
    int? completedSessions,
  }) {
    return TimerState(
      currentMode: currentMode ?? this.currentMode,
      seconds: seconds ?? this.seconds,
      isRunning: isRunning ?? this.isRunning,
      completedSessions: completedSessions ?? this.completedSessions,
    );
  }
}
```

`lib/providers/timer_provider.dart`:
```dart
import 'dart:async';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../models/timer_state.dart';

class TimerNotifier extends StateNotifier<TimerState> {
  Timer? _timer;
  
  TimerNotifier() : super(
    const TimerState(
      currentMode: TimerMode.focus,
      seconds: 25 * 60,
      isRunning: false,
      completedSessions: 0,
    ),
  );
  
  void startTimer() {
    if (state.isRunning) return;
    
    state = state.copyWith(isRunning: true);
    
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (state.seconds > 0) {
        state = state.copyWith(seconds: state.seconds - 1);
      } else {
        _onTimerComplete();
      }
    });
  }
  
  void stopTimer() {
    _timer?.cancel();
    state = state.copyWith(isRunning: false);
  }
  
  void resetTimer() {
    _timer?.cancel();
    state = state.copyWith(
      seconds: state.initialTime,
      isRunning: false,
    );
  }
  
  void switchMode(TimerMode newMode) {
    _timer?.cancel();
    state = TimerState(
      currentMode: newMode,
      seconds: _getInitialTime(newMode),
      isRunning: false,
      completedSessions: state.completedSessions,
    );
  }
  
  void _onTimerComplete() {
    stopTimer();
    
    if (state.currentMode == TimerMode.focus) {
      final newSessions = state.completedSessions + 1;
      final nextMode = newSessions % 4 == 0 
          ? TimerMode.longBreak 
          : TimerMode.shortBreak;
      
      state = TimerState(
        currentMode: nextMode,
        seconds: _getInitialTime(nextMode),
        isRunning: false,
        completedSessions: newSessions,
      );
    } else {
      // 휴식 완료 후 집중으로
      state = state.copyWith(
        currentMode: TimerMode.focus,
        seconds: _getInitialTime(TimerMode.focus),
      );
    }
  }
  
  int _getInitialTime(TimerMode mode) {
    switch (mode) {
      case TimerMode.focus:
        return 25 * 60;
      case TimerMode.shortBreak:
        return 5 * 60;
      case TimerMode.longBreak:
        return 15 * 60;
    }
  }
  
  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }
}

// Provider 정의
final timerProvider = StateNotifierProvider<TimerNotifier, TimerState>((ref) {
  return TimerNotifier();
});
```

### 📝 Step 4-3: UI에서 Provider 사용하기

`lib/main.dart` 수정:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'timer_screen.dart';

void main() {
  runApp(
    ProviderScope(  // Riverpod 사용을 위해 감싸기
      child: MyApp(),
    ),
  );
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Fomato 학습',
      theme: ThemeData(primarySwatch: Colors.green),
      home: TimerScreen(),
    );
  }
}
```

`lib/timer_screen.dart` 전면 수정:
```dart
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'providers/timer_provider.dart';
import 'models/timer_state.dart';

class TimerScreen extends ConsumerWidget {
  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final timerState = ref.watch(timerProvider);
    final timerNotifier = ref.read(timerProvider.notifier);
    
    String displayTime = '${(timerState.seconds ~/ 60).toString().padLeft(2, '0')}:${(timerState.seconds % 60).toString().padLeft(2, '0')}';
    Color modeColor = _getModeColor(timerState.currentMode);
    
    return Scaffold(
      appBar: AppBar(
        title: Text(timerState.modeTitle),
        backgroundColor: modeColor,
        centerTitle: true,
      ),
      backgroundColor: modeColor.withOpacity(0.1),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // 완료된 세션 표시
            Text(
              '완료한 집중: ${timerState.completedSessions}번',
              style: TextStyle(fontSize: 18, color: Colors.grey[600]),
            ),
            SizedBox(height: 20),
            
            // 타이머 표시
            Container(
              width: 200,
              height: 200,
              decoration: BoxDecoration(
                color: Colors.white,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                    color: modeColor.withOpacity(0.3),
                    blurRadius: 20,
                    spreadRadius: 5,
                  ),
                ],
              ),
              child: Center(
                child: Text(
                  displayTime,
                  style: TextStyle(
                    fontSize: 36,
                    fontWeight: FontWeight.bold,
                    color: modeColor,
                  ),
                ),
              ),
            ),
            
            SizedBox(height: 40),
            
            // 버튼들
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                ElevatedButton(
                  onPressed: timerState.isRunning 
                    ? timerNotifier.stopTimer 
                    : timerNotifier.startTimer,
                  child: Text(timerState.isRunning ? '정지' : '시작'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: timerState.isRunning ? Colors.red : modeColor,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
                SizedBox(width: 20),
                ElevatedButton(
                  onPressed: timerNotifier.resetTimer,
                  child: Text('리셋'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.grey,
                    foregroundColor: Colors.white,
                    padding: EdgeInsets.symmetric(horizontal: 30, vertical: 15),
                  ),
                ),
              ],
            ),
            
            SizedBox(height: 30),
            
            // 모드 전환 버튼들
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: TimerMode.values.map((mode) {
                return Padding(
                  padding: EdgeInsets.symmetric(horizontal: 5),
                  child: ElevatedButton(
                    onPressed: timerState.isRunning 
                      ? null 
                      : () => timerNotifier.switchMode(mode),
                    child: Text(_getModeLabel(mode)),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: timerState.currentMode == mode 
                        ? modeColor 
                        : Colors.grey[300],
                      foregroundColor: timerState.currentMode == mode 
                        ? Colors.white 
                        : Colors.black,
                      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 10),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
  
  Color _getModeColor(TimerMode mode) {
    switch (mode) {
      case TimerMode.focus:
        return Colors.green;
      case TimerMode.shortBreak:
        return Colors.blue;
      case TimerMode.longBreak:
        return Colors.purple;
    }
  }
  
  String _getModeLabel(TimerMode mode) {
    switch (mode) {
      case TimerMode.focus:
        return '집중';
      case TimerMode.shortBreak:
        return '짧은휴식';
      case TimerMode.longBreak:
        return '긴휴식';
    }
  }
}
```

### ✅ 테스트 해보기
1. 앱이 정상적으로 실행되는지 확인
2. 이전과 동일하게 타이머가 작동하는지 확인
3. Hot Reload가 더 빠르게 작동하는지 확인

### 💡 새로운 개념들
- **StateNotifier**: 복잡한 상태 관리를 위한 클래스
- **copyWith()**: 불변 객체의 일부만 변경하여 새 객체 생성
- **ConsumerWidget**: Provider를 사용할 수 있는 위젯
- **ref.watch()**: Provider 상태를 구독하여 변화 감지
- **ref.read()**: Provider에 접근하여 메서드 호출

---

## 🎉 다음 단계 미리보기

### Phase 5: 농장(할일) 시스템 추가
- BottomNavigationBar로 탭 화면 추가
- 간단한 할일 목록 만들기
- 타이머와 농장 연동

### Phase 6: 로컬 저장소
- SharedPreferences로 데이터 저장
- 앱 재시작해도 데이터 유지

### Phase 7: 통계 화면
- 완료한 세션 기록
- 간단한 캘린더 뷰

---

## 🔥 학습 팁

### 1. 단계별로 천천히
- 각 Phase를 완전히 이해하고 다음으로 넘어가세요
- 에러가 나면 당황하지 말고 차근차근 읽어보세요

### 2. 실험해보기
- 색상이나 텍스트를 바꿔보세요
- 시간을 1분으로 줄여서 빠르게 테스트해보세요
- print() 문으로 값이 어떻게 변하는지 확인해보세요

### 3. 공식 문서 활용
- [Flutter 위젯 카탈로그](https://docs.flutter.dev/ui/widgets)
- [Riverpod 공식 문서](https://riverpod.dev/)

### 4. 디버깅 방법
- Flutter Inspector 사용하기
- print() 문으로 상태 확인하기
- Hot Reload vs Hot Restart 구분하기

---

현재까지의 코드로도 이미 **완성도 높은 뽀모도로 타이머**입니다! 
각 단계를 차근차근 따라해보시고, 궁금한 점이 있으면 언제든 물어보세요. 🚀