import 'package:flutter/material.dart';

class StudyWelcomeWally extends StatefulWidget {
  final String title;

  const StudyWelcomeWally({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _StudyWelcomeWallyState();
}

// 질문 1 => MyHomePage 을 수정해 실습하라고 하셨으나,
// 로그인 페이지는 StatefulWidget 이 아닌 StatelessWidget 을 상속 받아 만들었어도 됐는 게 맞는지

class _StudyWelcomeWallyState extends State {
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
                decoration: BoxDecoration(
                  // border: Border.all(color: Colors.green),
                ),
              ),

              Expanded(
                child: Column(
                  children: [
                    Stack(
                      clipBehavior: Clip.none,
                      alignment: Alignment.topCenter,
                      children: [
                        Container(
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

                        Positioned(
                          top: 0,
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
                        onPressed: () {},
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
                        onPressed: () {},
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
                        onPressed: () {},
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
