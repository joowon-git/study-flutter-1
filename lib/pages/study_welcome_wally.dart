import 'package:flutter/material.dart';
import 'dart:async';

import 'package:study_wally/pages/signup_agree.dart'; // Timer, Stream, Completer 같은 비동기 유틸리티 클래스들 사용 가능

class StudyWelcomeWally extends StatefulWidget {
  final String title;

  const StudyWelcomeWally({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _StudyWelcomeWallyState();
}

// 질문 1 => MyHomePage 을 수정해 실습하라고 하셨으나,
// 로그인 페이지는 StatefulWidget 이 아닌 StatelessWidget 을 상속 받아 만들었어도 됐는 게 맞는지

class _StudyWelcomeWallyState extends State<StudyWelcomeWally>
    with SingleTickerProviderStateMixin {
  int _currentPaw = -1;

  final List<Map<String, double>> _pawPositions = [
    {'left': 20, 'top': 150, 'rotation': -0.3},
    {'left': 180, 'top': 100, 'rotation': 0.3},
    {'left': 230, 'top': 0, 'rotation': -0.2},
  ];

  // ✅ [추가 2] 이 두 줄 추가!
  late AnimationController _bounceController;
  late Animation<double> _bounceAnimation;

  @override
  void initState() {
    super.initState();

    // ✅ [추가 3] 바운스 애니메이션 설정 (이 블록 전체 추가!)
    _bounceController = AnimationController(
      duration: Duration(milliseconds: 200),
      vsync: this,
    );

    _bounceAnimation = Tween<double>(begin: -2, end: 2).animate(
      CurvedAnimation(parent: _bounceController, curve: Curves.easeInOut),
    );

    _bounceController.repeat(reverse: true);

    Future.delayed(Duration(seconds: 2), () {
      if (mounted) {
        _bounceController.stop();
      }
    });
    // ✅ [추가 3 끝]

    _startPawAnimation();
  }

  // ✅ [추가 4] dispose 메서드 추가!
  @override
  void dispose() {
    _bounceController.dispose();
    super.dispose();
  }

  // 반복 없이 한 번만 실행
  void _startPawAnimation() {
    // 0.5 초 후 -> 1번 발자국
    Future.delayed(Duration(milliseconds: 500), () {
      if (mounted) setState(() => _currentPaw = 0);
    });

    // 1.3초 후 -> 2번 발자국
    Future.delayed(Duration(milliseconds: 1300), () {
      if (mounted) setState(() => _currentPaw = 1);
    });

    // 2.1초 후 -> 3번 발자국
    Future.delayed(Duration(milliseconds: 2100), () {
      if (mounted) setState(() => _currentPaw = 2);
    });

    // 2.9초 후 -> 끝 (모두 사라짐)
    Future.delayed(Duration(milliseconds: 2900), () {
      if (mounted) setState(() => _currentPaw = -1);
    });
  }

  Widget _buildSparklingPaw(int index) {
    bool isActive = _currentPaw == index;
    double rotation = _pawPositions[index]['rotation'] ?? 0;

    return AnimatedScale(
      scale: isActive ? 1.2 : 0.0,
      duration: Duration(milliseconds: 700),
      curve: Curves.easeOutBack,
      child: AnimatedOpacity(
        opacity: isActive ? 0.2 : 0.0,
        duration: Duration(milliseconds: 300),
        child: Transform.rotate(
          angle: rotation,
          child: Icon(
            Icons.pets,
            size: 80,
            color: const Color.fromARGB(255, 77, 206, 172),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(30.0), // 자식들에게 줄 패딩
          child: Column(
            children: [
              // 상단 영역
              Container(
                height: 200,
                width: double.infinity,
                // color: Colors.red,
                alignment: Alignment.bottomLeft,
                decoration: BoxDecoration(
                  // border: Border.all(color: Colors.red, width: 2),
                ),
                child: Text(
                  '우리 동네 이웃 월리, \n내 반려동물의 친구가 되다.',
                  style: TextStyle(
                    fontSize: 26,
                    color: const Color.fromARGB(255, 77, 206, 172),
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              Container(
                height: 250,
                width: double.infinity,
                // color: Colors.orange[800],
                child: Stack(
                  children: [
                    for (int i = 0; i < 3; i++)
                      Positioned(
                        left: _pawPositions[i]['left'],
                        top: _pawPositions[i]['top'],
                        child: _buildSparklingPaw(i),
                      ),
                  ],
                ),
              ),
              Expanded(
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.topCenter,
                      children: [
                        AnimatedBuilder(
                          animation: _bounceAnimation,
                          builder: (context, child) {
                            return Transform.translate(
                              offset: Offset(0, _bounceAnimation.value),
                              child: child,
                            );
                          },
                          child: Container(
                            margin: const EdgeInsets.only(top: 30, bottom: 50),
                            padding: const EdgeInsets.symmetric(
                              horizontal: 30,
                              vertical: 10,
                            ),
                            decoration: BoxDecoration(
                              color: const Color.fromARGB(255, 215, 250, 235),
                              borderRadius: BorderRadius.circular(15),
                            ),
                            child: const Text(
                              '우리 동네에는 어떤 월리가 있을까요?',
                              style: TextStyle(
                                fontSize: 14,
                                color: Color.fromARGB(255, 23, 134, 86),
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ),
                        ),

                        AnimatedBuilder(
                          animation: _bounceAnimation,
                          builder: (context, child) {
                            return Positioned(
                              top: _bounceAnimation.value,
                              child: child!,
                            );
                          },
                          child: Icon(
                            Icons.arrow_drop_down,
                            size: 150,
                            color: const Color.fromARGB(255, 215, 250, 235),
                          ),
                        ),
                      ],
                    ),

                    // 카카오 로그인
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupAgree(title: '회원 가입'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: const Color(0xFFFFE812),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.chat_bubble, color: Colors.black),
                            Expanded(
                              child: Text(
                                '카카오 로그인',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.black,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(width: 24),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12), // 버튼 사이 간격
                    // 휴대폰 로그인
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: OutlinedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupAgree(title: '회원 가입'),
                            ),
                          );
                        },
                        style: OutlinedButton.styleFrom(
                          side: const BorderSide(color: Colors.grey),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.phone_android, color: Colors.black),
                            Expanded(
                              child: Text(
                                '휴대폰 로그인',
                                textAlign: TextAlign.center,
                                style: TextStyle(color: Colors.black),
                              ),
                            ),
                            SizedBox(width: 24),
                          ],
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),

                    // Apple 로그인
                    SizedBox(
                      width: double.infinity,
                      height: 52,
                      child: ElevatedButton(
                        onPressed: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => SignupAgree(title: '회원 가입'),
                            ),
                          );
                        },
                        style: ElevatedButton.styleFrom(
                          backgroundColor: Colors.black,
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(8),
                          ),
                        ),
                        child: Row(
                          children: const [
                            Icon(Icons.apple, color: Colors.white),
                            Expanded(
                              child: Text(
                                'Apple 로그인',
                                textAlign: TextAlign.center,
                                style: TextStyle(
                                  color: Colors.white,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ),
                            SizedBox(width: 24),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
