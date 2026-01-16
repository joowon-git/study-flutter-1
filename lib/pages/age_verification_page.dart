import 'package:flutter/material.dart';
import 'package:study_wally/pages/upload_profile_page.dart';

class AgeVerificationPage extends StatefulWidget {
  final String title;

  const AgeVerificationPage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _AgeVerificationPage();
}

class _AgeVerificationPage extends State<AgeVerificationPage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                '월리 서비스는 만 19세 이상 이용 가능해요!',
                style: TextStyle(
                  fontSize: 23,
                  color: const Color.fromARGB(255, 64, 64, 64),
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text.rich(
                TextSpan(
                  style: TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 23,
                    color: const Color.fromARGB(255, 69, 194, 140),
                  ),
                  children: [
                    TextSpan(text: '현재 만 19세 이상인가요?'),
                    TextSpan(
                      text: '*',
                      style: TextStyle(
                        color: const Color.fromARGB(255, 224, 93, 50),
                        fontSize: 30,
                      ),
                    ),
                  ],
                ),
              ),
              Text(
                '원활한 서비스 이용을 위한 질문으로,',
                style: TextStyle(
                  color: const Color.fromARGB(255, 129, 128, 128),
                  fontSize: 15,
                ),
              ),
              Text(
                '회원가입 시 사용자 정보 수집 목적 이외 사용되지 않습니다.',
                style: TextStyle(
                  color: const Color.fromARGB(255, 129, 128, 128),
                  fontSize: 15,
                ),
              ),
              SizedBox(height: 60),
              Center(
                child: ElevatedButton(
                  onPressed: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => UploadProfilePage(title: '회원 가입'),
                      ),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color.fromARGB(255, 70, 184, 136),
                    padding: EdgeInsets.symmetric(horizontal: 70, vertical: 20),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(40),
                    ),
                  ),
                  child: Text(
                    '네, 만 19세 이상입니다.',
                    style: TextStyle(
                      color: Colors.white,
                      fontSize: 19,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),
              SizedBox(height: 400),
              Center(
                child: Column(
                  children: [
                    Text(
                      '만 19세 이상이 아니신가요?',
                      style: TextStyle(
                        fontSize: 16,
                        color: const Color.fromARGB(255, 236, 91, 80),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    SizedBox(height: 4),
                    Container(
                      width: 190,
                      height: 1.5,
                      color: const Color.fromARGB(255, 236, 91, 80),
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
