import 'package:flutter/material.dart';
import 'package:study_wally/pages/create_nickname_page.dart';

class UploadProfilePage extends StatefulWidget {
  final String title;

  const UploadProfilePage({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _UploadProfilePage();
}

class _UploadProfilePage extends State<UploadProfilePage> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          widget.title,
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        leading: BackButton(),
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  '회원님의 얼굴이 잘 보이는 프로필 사진을 업로드해 주세요!',
                  style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                ),
                Text(
                  '반려동물과 함께 찍은 사진도 괜찮아요.',
                  style: TextStyle(
                    fontSize: 18,
                    color: const Color.fromARGB(255, 166, 166, 166),
                  ),
                ),
                Text(
                  '반려동물만 나온 사진은 사용할 수 없어요.',
                  style: TextStyle(
                    fontSize: 18,
                    color: const Color.fromARGB(255, 107, 107, 107),
                    fontWeight: FontWeight.bold,
                  ),
                ),
                SizedBox(height: 30),
                Center(child: _buildUploadButton()),
                SizedBox(height: 40),
                Text(
                  '프로필 사진 예시',
                  style: TextStyle(fontSize: 21, fontWeight: FontWeight.bold),
                ),
                SizedBox(height: 20),
                _buildExampleImages(),
                SizedBox(height: 30),
                Container(
                  padding: const EdgeInsets.all(10),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 238, 237, 237),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  // height: 130,
                  child: Container(
                    padding: EdgeInsets.all(10),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Icon(
                          Icons.info_outline,
                          size: 28,
                          color: const Color.fromARGB(255, 170, 170, 170),
                        ),
                        SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            '해당 사진은 월리 서비스의 프로필 사진으로 사용되며, 돌봄 이용 시 신원을 확인하는 목적으로 회원님과 예약을 진행하는 돌보미인 월리에게만 공개됩니다.',
                            style: TextStyle(
                              fontSize: 16,
                              color: const Color.fromARGB(255, 147, 147, 147),
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: SizedBox(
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
              disabledBackgroundColor: Colors.grey[300],
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.zero, // 모서리 없애기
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
      ),
    );
  }

  Widget _buildUploadButton() {
    return GestureDetector(
      onTap: () {
        // TODO: 이미지 선택 로직
        print('이미지 업로드 클릭!');
      },
      child: Container(
        width: 200,
        height: 200,
        decoration: BoxDecoration(
          color: const Color.fromARGB(255, 245, 244, 244),
          shape: BoxShape.circle,
        ),
        child: Icon(
          Icons.add,
          size: 40,
          color: const Color.fromARGB(255, 186, 186, 186),
        ),
      ),
    );
  }

  // 예시 이미지들
  Widget _buildExampleImages() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceAround,
      children: [
        _buildExampleItem('assets/images/example1.png', true),
        _buildExampleItem('assets/images/example2.png', true),
        _buildExampleItem('assets/images/example3.png', false),
      ],
    );
  }

  // 개별 예시 아이템
  Widget _buildExampleItem(String imagePath, bool isGood) {
    return Column(
      children: [
        Container(
          width: 100,
          height: 100,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            border: Border.all(
              color: isGood ? Colors.blue : Colors.red,
              width: 3,
            ),
          ),
          child: ClipOval(
            child: Image.asset(
              imagePath,
              fit: BoxFit.cover,
              errorBuilder: (context, error, stackTrace) {
                return Container(
                  color: Colors.grey[300],
                  child: Icon(Icons.person, size: 40),
                );
              },
            ),
          ),
        ),
        SizedBox(height: 8),
        Text(
          isGood ? 'O' : 'X',
          style: TextStyle(
            color: isGood ? Colors.blue : Colors.red,
            fontWeight: FontWeight.w900,
            fontSize: 20,
          ),
        ),
      ],
    );
  }
}
