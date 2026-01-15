import 'package:flutter/material.dart';
import 'package:study_wally/pages/age_verification_page.dart';

class SignupAgree extends StatefulWidget {
  final String title;

  const SignupAgree({super.key, required this.title});

  @override
  State<StatefulWidget> createState() => _SignupAgree();
}

class _SignupAgree extends State<SignupAgree> {
  bool _allChecked = false;
  bool _serviceChecked = false;
  bool _personalInfoChecked = false;
  bool _marketingChecked = false;

  // ✅ 동그라미 체크박스 위젯 만드는 메서드
  Widget _buildCircleCheckbox({
    required bool value,
    required ValueChanged<bool> onChanged,
  }) {
    return GestureDetector(
      onTap: () => onChanged(!value),
      child: Container(
        width: 24,
        height: 24,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          color: value
              ? Color.fromARGB(255, 70, 196, 142) // 체크됨 = 녹색 배경
              : Colors.transparent, // 안됨 = 투명
          border: Border.all(
            color: value
                ? Color.fromARGB(255, 70, 196, 142)
                : Colors.grey[300]!, // 더 연한 회색 테두리
            width: 2,
          ),
        ),
        // ✅ 여기 수정! 항상 아이콘 보이게
        child: Icon(
          Icons.check,
          size: 16,
          color: value
              ? Colors
                    .white // 체크됨 = 흰색 아이콘
              : Colors.grey[300], // 안됨 = 연한 회색 아이콘
        ),
      ),
    );
  }

  // ✅ 약관 항목 한 줄 만드는 메서드
  Widget _buildTermsRow({
    required String title,
    required bool value,
    required ValueChanged<bool> onChanged,
    bool isRequired = true,
  }) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          _buildCircleCheckbox(value: value, onChanged: onChanged),
          SizedBox(width: 12),
          Text.rich(
            TextSpan(
              style: TextStyle(
                color: const Color.fromARGB(255, 97, 97, 97),
                fontSize: 19,
              ),
              children: [
                TextSpan(text: isRequired ? '(필수) ' : '(선택) '),
                TextSpan(
                  text: '$title',
                  style: TextStyle(decoration: TextDecoration.underline),
                ),
              ],
            ),
          ),

          Spacer(),
          Icon(Icons.chevron_right, color: Colors.grey), // 상세보기 화살표
        ],
      ),
    );
  }

  // ✅ 전체 동의 처리
  void _onAllChecked(bool value) {
    setState(() {
      _allChecked = value;
      _serviceChecked = value;
      _personalInfoChecked = value;
      _marketingChecked = value;
    });
  }

  // ✅ 개별 체크 시 전체동의 상태 업데이트
  void _updateAllChecked() {
    setState(() {
      _allChecked =
          _serviceChecked && _personalInfoChecked && _marketingChecked;
    });
  }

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
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('만나서 반가워요! 🐶🐱', style: TextStyle(fontSize: 24)),
              RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 24, color: Colors.black),

                  children: [
                    TextSpan(
                      text: '월리',
                      style: TextStyle(
                        fontSize: 24,
                        color: Color.fromARGB(255, 70, 196, 142),
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    TextSpan(text: '와 함께 하기 위해'),
                  ],
                ),
              ),
              RichText(
                text: TextSpan(
                  style: TextStyle(fontSize: 24, color: Colors.black),
                  children: [
                    TextSpan(
                      text: '이용 약관',
                      style: TextStyle(fontWeight: FontWeight.bold),
                    ),
                    TextSpan(text: '에 동의해 주세요!'),
                  ],
                ),
              ),
              SizedBox(height: 340),
              Container(
                padding: EdgeInsets.symmetric(vertical: 16),
                decoration: BoxDecoration(
                  // color: Colors.grey[100],
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    _buildCircleCheckbox(
                      value: _allChecked,
                      onChanged: _onAllChecked,
                    ),
                    SizedBox(width: 12),
                    Text(
                      '모두 동의해요',
                      style: TextStyle(
                        fontSize: 21,
                        fontWeight: FontWeight.bold,
                        color: Color.fromARGB(255, 70, 196, 142),
                      ),
                    ),
                  ],
                ),
              ),
              Divider(),
              _buildTermsRow(
                title: '서비스 이용약관',
                value: _serviceChecked,
                onChanged: (v) {
                  setState(() => _serviceChecked = v);
                  _updateAllChecked();
                },
                isRequired: true,
              ),
              _buildTermsRow(
                title: '개인정보 처리방침',
                value: _personalInfoChecked,
                onChanged: (v) {
                  setState(() => _personalInfoChecked = v);
                  _updateAllChecked();
                },
                isRequired: true,
              ),
              _buildTermsRow(
                title: '마케팅 활용방침',
                value: _marketingChecked,
                onChanged: (v) {
                  setState(() => _marketingChecked = v);
                  _updateAllChecked();
                },
                isRequired: true,
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        child: SizedBox(
          width: double.infinity,
          height: 60,
          child: ElevatedButton(
            onPressed: (_allChecked)
                ? () {
                    // 다음 화면으로 이동
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) =>
                            AgeVerificationPage(title: '회원 가입'),
                      ),
                    );
                  }
                : null,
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
}
