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

*다음: Phase 2 - Timer 클래스와 실제 카운트다운*