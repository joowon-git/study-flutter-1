import 'package:flutter/material.dart';

class CreateNicknamePage extends StatefulWidget {
  final String title;

  const CreateNicknamePage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _CreateNicknamePage();
}

class _CreateNicknamePage extends State<CreateNicknamePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: Padding(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    SizedBox(height: 20),
                    Text.rich(
                      style: TextStyle(fontSize: 22),
                      TextSpan(
                        children: [
                          TextSpan(
                            text: '닉네임을 생성해 주세요.',
                            style: TextStyle(fontWeight: FontWeight.bold),
                          ),
                          TextSpan(
                            text: '*',
                            style: TextStyle(color: Colors.red, fontSize: 30),
                          ),
                        ],
                      ),
                    ),
                    Text(
                      '동네 이웃들과 소통할 새로운 닉네임을 생성해 주세요!',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 150, 150, 150),
                        fontSize: 16,
                      ),
                    ),
                    SizedBox(height: 2),
                    Text.rich(
                      TextSpan(
                        children: [
                          WidgetSpan(
                            alignment: PlaceholderAlignment.middle,
                            child: Icon(
                              Icons.info_outline,
                              color: const Color.fromARGB(255, 50, 197, 143),
                            ),
                          ),
                          TextSpan(
                            text: '월리는 실명으로 활동해요!',
                            style: TextStyle(
                              color: const Color.fromARGB(255, 50, 197, 143),
                            ),
                          ),
                        ],
                      ),
                    ),
                    SizedBox(height: 30),
                    TextField(
                      cursorColor: const Color.fromARGB(255, 60, 207, 173),
                      decoration: InputDecoration(
                        hintText: '닉네임',
                        hintStyle: TextStyle(
                          color: const Color.fromARGB(255, 120, 120, 120),
                          fontSize: 22,
                        ),
                        focusedBorder: UnderlineInputBorder(
                          borderSide: BorderSide(
                            color: const Color.fromARGB(255, 60, 207, 173),
                            width: 2,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
            SizedBox(
              width: double.infinity,
              height: 60,
              child: ElevatedButton(
                onPressed: () {
                  Navigator.push(
                    context,
                    MaterialPageRoute(
                      builder: (context) => CreateNicknamePage(title: '회원 가입'),
                    ),
                  );
                },
                style: ElevatedButton.styleFrom(
                  backgroundColor: Color.fromARGB(255, 223, 222, 222),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.zero,
                  ),
                ),
                child: Text(
                  '다음',
                  style: TextStyle(
                    fontSize: 19,
                    fontWeight: FontWeight.bold,
                    color: const Color.fromARGB(255, 178, 178, 178),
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
