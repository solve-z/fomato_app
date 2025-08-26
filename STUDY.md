# 🍅 Fomato 앱 학습 개념 정리

## 🚀 Phase 1: 초간단 타이머 앱

### 📚 핵심 개념

#### 1. **StatefulWidget vs StatelessWidget**

**StatelessWidget** (상태 없는 위젯)
```dart
class MyWidget extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Text('변하지 않는 텍스트');
  }
}
```
- 한번 그려지면 **변하지 않음**
- 데이터가 고정적 (예: 제목, 로고)
- 성능상 더 효율적

**StatefulWidget** (상태 있는 위젯)
```dart
class TimerScreen extends StatefulWidget {
  @override
  _TimerScreenState createState() => _TimerScreenState();
}

class _TimerScreenState extends State<TimerScreen> {
  int _seconds = 60;  // 이 값이 변할 수 있음
  
  @override
  Widget build(BuildContext context) {
    return Text('$_seconds초');  // 변하는 텍스트
  }
}
```
- 내부 데이터가 **변할 수 있음**
- 사용자 상호작용, 애니메이션 등에 사용

#### 2. **setState()의 동작 원리**

```dart
void _startTimer() {
  setState(() {
    _isRunning = true;  // 상태 변경
  });
  // setState 호출 → build() 자동 실행 → 화면 업데이트
}
```

**동작 순서:**
1. `setState()` 호출
2. Flutter가 "화면을 다시 그려야겠다" 인식
3. `build()` 메서드 자동 실행
4. 새로운 UI가 화면에 표시

**주의사항:**
- setState() 안에서만 상태 변경
- 비동기 작업에서는 mounted 체크 필요

#### 3. **build() 메서드의 역할**

```dart
@override
Widget build(BuildContext context) {
  return Scaffold(     // ← 실제 화면 구조를 여기서 정의
    appBar: AppBar(...),
    body: Center(...),
  );
}
```

**언제 호출되나요?**
- 위젯이 처음 생성될 때
- `setState()` 호출될 때
- 부모 위젯이 다시 그려질 때
- Hot Reload 할 때

#### 4. **MainAxisAlignment.center 정렬**

```dart
Column(
  mainAxisAlignment: MainAxisAlignment.center,    // 세로 가운데
  crossAxisAlignment: CrossAxisAlignment.center,  // 가로 가운데
  children: [...],
)
```

**MainAxisAlignment 옵션들:**
- `start`: 위쪽 정렬
- `center`: 가운데 정렬 ⭐
- `end`: 아래쪽 정렬
- `spaceBetween`: 위젯들 사이 공간 균등 분배
- `spaceEvenly`: 모든 공간 균등 분배

**CrossAxisAlignment 옵션들:**
- `start`: 왼쪽 정렬
- `center`: 가운데 정렬
- `end`: 오른쪽 정렬
- `stretch`: 가로폭 전체 채우기

### 🎨 UI 위젯들

#### 1. **기본 위젯 구조**
```dart
Scaffold(           // 화면의 기본 골격
  appBar: AppBar(),  // 상단바
  body: Center(),    // 본문
)
```

#### 2. **Column 위젯**
```dart
Column(
  mainAxisAlignment: MainAxisAlignment.center,
  children: [
    Text('첫 번째'),
    SizedBox(height: 30),  // 간격
    Text('두 번째'),
  ],
)
```
- 세로 방향으로 위젯들을 배치
- `children`에 위젯 리스트 전달

#### 3. **Text 위젯 스타일링**
```dart
Text(
  '$_seconds초',
  style: TextStyle(
    fontSize: 48,                // 글자 크기
    fontWeight: FontWeight.bold, // 글자 굵기
    color: Colors.green[800],    // 글자 색상
  ),
),
```

#### 4. **ElevatedButton 스타일링**
```dart
ElevatedButton(
  style: ElevatedButton.styleFrom(
    backgroundColor: Colors.green,     // 배경색
    foregroundColor: Colors.white,     // 텍스트 색
    padding: EdgeInsets.symmetric(     // 내부 여백
      horizontal: 40, 
      vertical: 15
    ),
    shape: RoundedRectangleBorder(     // 모양
      borderRadius: BorderRadius.circular(10),
    ),
  ),
  child: Text('버튼'),
)
```

### 🔄 실제 동작 흐름

```dart
// 1. 사용자가 버튼 클릭
onPressed: _isRunning ? _stopTimer : _startTimer,

// 2. _startTimer 실행
void _startTimer() {
  setState(() {          // ← setState 호출
    _isRunning = true;   // ← 상태 변경
  });                    // ← build() 자동 호출
}

// 3. build()에서 새로운 UI 생성
Text(_isRunning ? '정지' : '시작')  // ← 버튼 텍스트 변경
```

### 💡 실습 팁

1. **print() 활용하기**
```dart
void _startTimer() {
  print('타이머 시작!');  // 콘솔에서 확인
  setState(() {
    _isRunning = true;
  });
}
```

2. **Hot Reload 사용하기**
- `r` 키: 빠른 새로고침
- 상태 유지하면서 UI만 업데이트

3. **색상 실험하기**
```dart
Colors.green        // 기본 초록
Colors.green[800]   // 더 진한 초록
Colors.blue.shade300 // 밝은 파랑
```

---

## 🔥 Phase 2: 실제 타이머 동작 구현

### 📚 핵심 개념

#### 1. **Timer.periodic - 반복 실행**

```dart
import 'dart:async';  // Timer 사용을 위해 import 필요

Timer? _timer;  // nullable Timer 객체

void _startTimer() {
  _timer = Timer.periodic(Duration(seconds: 1), (timer) {
    // 1초마다 이 부분이 실행됨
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
```

**Timer.periodic의 동작:**
- `Duration(seconds: 1)`: 1초마다 반복
- `(timer) => { }`: 매번 실행될 코드
- `timer.cancel()`: 타이머 정지

**중요한 버그 수정사항들:**
```dart
void _startTimer() {
  if (_isRunning) return;  // ⭐ 중복 시작 방지
  
  setState(() {
    _isRunning = true;
  });
  // 타이머 생성...
}

void _stopTimer() {
  _timer?.cancel();  // ⭐ 타이머 완전 정리
  setState(() {
    _isRunning = false;
  });
}
```

#### 2. **dispose() - 리소스 정리**

```dart
@override
void dispose() {
  _timer?.cancel();  // 메모리 누수 방지
  super.dispose();   // 부모 클래스의 dispose 호출
}
```

**언제 호출되나요?**
- 위젯이 화면에서 제거될 때
- 다른 화면으로 이동할 때
- 앱이 종료될 때

**왜 필요한가요?**
- Timer가 계속 실행되면 메모리 누수 발생
- 앱이 느려지고 배터리 소모 증가
- 예상치 못한 오류 발생 가능

#### 3. **showDialog - 팝업 창**

```dart
void _showCompletionDialog() {
  showDialog(
    context: context,
    barrierDismissible: false,  // ⭐ 바깥 터치로 닫기 방지
    builder: (context) => AlertDialog(
      title: Text('🎉 완료!'),
      content: Text('1분 집중을 완료했습니다!'),
      actions: [
        TextButton(
          onPressed: () {
            Navigator.pop(context);  // 다이얼로그 닫기
            _resetTimer();           // 타이머 리셋
          },
          child: Text('확인'),
        ),
      ],
    ),
  );
}
```

**showDialog 구성 요소:**
- `context`: 현재 화면 정보
- `builder`: 다이얼로그 UI 구성
- `barrierDismissible: false`: 중복 표시 방지 ⭐
- `Navigator.pop()`: 다이얼로그 닫기

#### 4. **String Formatting - 시간 표시**

```dart
String displayTime = '${(_seconds ~/ 60).toString().padLeft(2, '0')}:${(_seconds % 60).toString().padLeft(2, '0')}';
```

**단계별 분석:**
```dart
int totalSeconds = 125;  // 예시: 2분 5초

// 1. 분 계산
int minutes = totalSeconds ~/ 60;     // 125 ÷ 60 = 2분
// ~/ 는 정수 나눗셈 (소수점 버림)

// 2. 초 계산  
int seconds = totalSeconds % 60;      // 125 % 60 = 5초
// % 는 나머지 연산

// 3. 두 자리 수로 만들기
String minuteStr = minutes.toString().padLeft(2, '0');  // "02"
String secondStr = seconds.toString().padLeft(2, '0');  // "05"

// 4. 최종 결과
String result = '$minuteStr:$secondStr';  // "02:05"
```

**padLeft(2, '0')의 동작:**
- `"5".padLeft(2, '0')` → `"05"`
- `"12".padLeft(2, '0')` → `"12"` (이미 2자리)

#### 5. **조건부 색상 변경**

```dart
Text(
  displayTime,
  style: TextStyle(
    fontSize: 64,
    fontWeight: FontWeight.bold,
    color: _seconds <= 10 ? Colors.red : Colors.green[800],  // ⭐ 조건부 색상
  ),
),
```

**삼항 연산자 문법:**
```dart
조건 ? 참일때값 : 거짓일때값

_seconds <= 10 ? Colors.red : Colors.green[800]
// 10초 이하면 빨간색, 아니면 초록색
```

### 🔧 버그 수정 사항들

#### 1. **중복 시작 방지**
```dart
// 문제: 시작 버튼을 여러 번 누르면 타이머가 빨라짐
// 해결: 이미 실행 중이면 무시
void _startTimer() {
  if (_isRunning) return;  // ⭐ 추가
  // ...
}
```

#### 2. **정지 기능 수정**
```dart
// 문제: 정지 버튼이 동작하지 않음
// 해결: 타이머를 실제로 취소
void _stopTimer() {
  _timer?.cancel();  // ⭐ 추가
  setState(() {
    _isRunning = false;
  });
}
```

#### 3. **AlertDialog 중복 방지**
```dart
// 문제: 완료 알림이 여러 번 표시됨
// 해결: 바깥 터치로 닫기 방지
showDialog(
  context: context,
  barrierDismissible: false,  // ⭐ 추가
  builder: (context) => AlertDialog(...),
);
```

#### 4. **리셋 기능 개선**
```dart
// 문제: 리셋 시 타이머가 완전히 정지되지 않음
// 해결: 정지를 먼저 실행
void _resetTimer() {
  _stopTimer();  // ⭐ 먼저 정지
  setState(() {
    _seconds = 60;
  });
}
```

### ✅ 테스트 해보기

#### 1. **타이머 카운트다운 테스트**
- 앱 실행 후 시작 버튼 클릭
- 화면의 시간이 1초씩 감소하는지 확인
- `01:00` → `00:59` → `00:58` 순으로 변경

#### 2. **버튼 동작 테스트**
- **시작**: 타이머가 시작되고 버튼이 '정지'로 변경
- **정지**: 타이머가 멈추고 버튼이 '시작'으로 변경
- **리셋**: 타이머가 01:00으로 초기화

#### 3. **완료 알림 테스트**
- 시간을 10초로 줄여서 빠르게 테스트:
```dart
int _seconds = 10;  // 임시로 10초로 설정
```
- 0초가 되면 "🎉 완료!" 알림창 확인
- 확인 버튼 클릭 시 타이머가 리셋되는지 확인

#### 4. **색상 변경 테스트**
- 10초 이하가 되면 빨간색으로 변경되는지 확인
- 11초 이상에서는 초록색인지 확인

### 💡 추가 실험해보기

#### 1. **시간 수정해보기**
```dart
int _seconds = 10;   // 테스트용 10초
int _seconds = 300;  // 5분 타이머
```

#### 2. **색상 바꿔보기**
```dart
color: _seconds <= 10 ? Colors.orange : Colors.blue[600],
```

#### 3. **완료 메시지 바꿔보기**
```dart
content: Text('집중 시간이 끝났어요! 잘했습니다! 👏'),
```

### 🐛 디버깅 팁

#### 1. **콘솔 로그 활용**
```dart
void _startTimer() {
  print('타이머 시작: $_seconds초');  // 상태 확인
  // ...
}
```

#### 2. **Hot Reload vs Hot Restart**
- `r`: Hot Reload (UI 변경사항만)
- `R`: Hot Restart (전체 앱 재시작)
- 타이머 관련 버그는 Hot Restart로 테스트

#### 3. **Flutter Inspector 사용**
- VSCode 오른쪽 패널에서 위젯 구조 확인
- 상태 변수 값 실시간 모니터링

---

*다음: Phase 3 - 25분 뽀모도로 타이머로 확장*