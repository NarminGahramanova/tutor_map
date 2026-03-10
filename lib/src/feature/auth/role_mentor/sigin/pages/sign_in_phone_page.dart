import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../provider/mentor_sign_in_provider.dart';
import '../widgets/mentor_stepper.dart';
import '../widgets/phone_input.dart';
import '../widgets/primary_button.dart';
class SignInPhonePage extends StatelessWidget {
  const SignInPhonePage({super.key});
  @override
  Widget build(BuildContext context) {
    final p = context.watch<MentorSignInProvider>();
    return Scaffold(
      backgroundColor: const Color(0xFFCED2FF),
      
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 70.0),
          child: Column(
            children: [
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'TutorMap-ə xoş gəldin!',
                    style:
                        TextStyle(fontSize: 20, fontWeight: FontWeight.w800),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Müəllim kimi qeydiyyatdan keç və dərs verməyə başla',
                    style: TextStyle(fontSize: 12, ),
                  ),
                ],
              ),
              Stack(
                children:[ 
                  Image.asset('assets/images/teacher_sign_in.png')]),
              Container(
                height: 2000,
                width: double.infinity,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(30.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const MentorStepper(current: 1),
                      const SizedBox(height: 22),
                      const Text(
                        'Mobil nomre',
                        style: TextStyle(
                            fontSize: 14, fontWeight: FontWeight.w700),
                      ),
                      const SizedBox(height: 10),
                      PhoneInput(
                        countryCode: p.data.countryCode,
                        onCountryChanged: (v) => context
                            .read<MentorSignInProvider>()
                            .setCountryCode(v),
                        onPhoneChanged: (v) =>
                            context.read<MentorSignInProvider>().setPhone(v),
                      ),
                      const SizedBox(height: 16),
                      PrimaryButton(
                        text: 'Davam et',
                        onPressed: p.canContinue ? () {} : null,
                      ),
                      const SizedBox(height: 22),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
