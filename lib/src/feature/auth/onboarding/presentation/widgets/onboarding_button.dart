import 'package:flutter/material.dart';
import 'package:tutotmap/src/feature/auth/onboarding/onboarding_select/onboarding_select_role.dart';

class OnboardingButton extends StatelessWidget {
  final bool isLast;
  final VoidCallback onNext;
  const OnboardingButton({
    super.key,
    required this.isLast,
    required this.onNext,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 32),
      child: SizedBox(
        width: double.infinity,
        height: 50,
        child: Row(
          children: [
            Expanded(
              child: OutlinedButton(
                onPressed: (){
                Navigator.push(context,MaterialPageRoute(builder: (_)=>OnboardingSelectRole()));
                },style: OutlinedButton.styleFrom(
                  side:BorderSide(
                    color: Color(0xFFFFFFFF)
                  )
                ),
               
                child: Text('Keç',style: TextStyle(color: Colors.black,fontSize: 16),),
              ),
            ),
            Expanded(
              flex: 2,
              child: ElevatedButton(
                
                onPressed: onNext,
                style: ElevatedButton.styleFrom(
                  
                  backgroundColor: Color(0xFF949EFF),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(25),
                  ),
                ),
                child: Text('Davam et', style: TextStyle(color: Colors.white,fontSize:16)),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
