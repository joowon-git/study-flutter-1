import 'package:flutter/material.dart';
import 'package:study_wally/pages/study_welcome_wally.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Demo',
      theme: ThemeData(
        // This is the theme of your application.
        //
        // TRY THIS: Try running your application with "flutter run". You'll see
        // the application has a purple toolbar. Then, without quitting the app,
        // try changing the seedColor in the colorScheme below to Colors.green
        // and then invoke "hot reload" (save your changes or press the "hot
        // reload" button in a Flutter-supported IDE, or press "r" if you used
        // the command line to start the app).
        //
        // Notice that the counter didn't reset back to zero; the application
        // state is not lost during the reload. To reset the state, use hot
        // restart instead.
        //
        // This works for code too, not just values: Most code changes can be
        // tested with just a hot reload.
        // 전체 앱에 Font Family 설정
        fontFamily: 'noto_sans',
        colorScheme: .fromSeed(
          seedColor: const Color.fromARGB(255, 248, 192, 87),
        ),
      ),
      // home: const MyHomePage(title: 'Flutter Demo Home Page 👍'),
      home: const StudyWelcomeWally(title: '우리 동네 이웃 월리, 내 반려동물의 친구가 되다.'),
    );
  }
}
