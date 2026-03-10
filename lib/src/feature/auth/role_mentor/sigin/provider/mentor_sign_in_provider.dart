import 'package:flutter/material.dart';
import 'package:tutotmap/src/feature/auth/role_mentor/sigin/provider/models/mentor_sign_in_data.dart';

class MentorSignInProvider extends ChangeNotifier {
  MentorSignInData _data = MentorSignInData(countryCode: 'AZ +944', phone: '');

  MentorSignInData get data => _data;
  void setCountryCode(String value) {
    _data = _data.copyWith(countryCode: value);
    notifyListeners();
  }

  void setPhone(String value) {
    final onlyDigits = value.replaceAll(RegExp(r'[^0-9]'), '');
    _data = _data.copyWith(phone: onlyDigits);
    notifyListeners();
  }

  bool get canContinue => _data.phone.length>=7;
}
