import 'package:flutter/material.dart';
import 'package:tutotmap/src/feature/auth/onboarding/onboarding_select/card_widget.dart';
import 'package:tutotmap/src/feature/auth/onboarding/onboarding_select/data/model/onboarding_select_data.dart';
import 'package:tutotmap/src/feature/auth/role_mentor/sigin/pages/sign_in_phone_page.dart';

class OnboardingSelectRole extends StatelessWidget {
  const OnboardingSelectRole({super.key});

  @override
  Widget build(BuildContext context) {
    final cards = [
      const OnboardingSelectData(
        title: 'Müəlliməm',
        description: 'Dərslərini paylaş, tələbələr tap və profilini yarat.',
        imagePath: 'assets/images/teacher.png',
        icon: Icon(Icons.data_array),
        color: Color(0xFF949EFF),
      ),
      const OnboardingSelectData(
        title: 'Tələbəyəm',
        description: 'Ərazinə uyğun müəllim tap və dərslərə başla.',
        imagePath: 'assets/images/student.png',
        icon: Icon(Icons.data_array),
        color: Color(0xFFA6DCFF),
      ),
    ];

    return Scaffold(
        body: SafeArea(
      child: Padding(
        padding: const EdgeInsets.all(10.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Text(
              'TutorMap-ə necə qoşulmaq istəyirsən?',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            Padding(
              padding: const EdgeInsets.all(10.0),
              child: Text(
                  'TutorMap sənə uyğun təcrübə təqdim etməsi üçün rolunu seç. Seçiminə görə qeydiyyat mərhələsi fərqli olacaq.',
                  style: TextStyle(fontSize: 13, color: Colors.grey.shade600),
                  textAlign: TextAlign.center),
            ),
            SizedBox(
              height: 20,
            ),
            SizedBox(
              height: 600,
              child: Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Padding(
                    padding: const EdgeInsets.all(8.0),
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        SizedBox(
                          width: 165,
                          height: 236,
                          child: CardWidget(
                            data: cards[0],
                            isSelected: true,
                            onTap: () {
                              print('müəllim seçildi');
                            },
                          ),
                        ),
                        const SizedBox(width: 12),
                        SizedBox(
                          width: 165,
                          height: 236,
                          child: CardWidget(
                            data: cards[1],
                            isSelected: true,
                            onTap: () {
                              print('telebe seçildi');
                            },
                          ),
                        ),
                      ],
                    ),
                  ),
                  SizedBox(
                    height: 10,
                  ),
                  Column(
                    children: [
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {},
                          child: Text(
                            'Davam et',
                            style: TextStyle(color: Colors.grey.shade600),
                          ),
                          style: OutlinedButton.styleFrom(
                              backgroundColor:
                                  Color.fromARGB(255, 225, 223, 250),
                              side: BorderSide(color: Color(0xFFF5F4FF))),
                        ),
                      ),
                      GestureDetector(
                        onTap: (
                          
                        ) {
                          Navigator.push(
  context,
  MaterialPageRoute(builder: (context) => SignInPhonePage()),
);
                        },
                        child: Text.rich(
                          TextSpan(
                            text: 'Hesabınız var?',
                            style: TextStyle(
                              color: Color(0xFF9098B1),
                              fontSize: 14,
                            ),
                            children: [
                              TextSpan(
                                text: 'Giriş edin',
                                style: TextStyle(
                                  color: Color(0xFF7380FF),
                                  fontSize: 14,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                ],
              ),
            ),
          ],
        ),
      ),
    ));
  }
}
