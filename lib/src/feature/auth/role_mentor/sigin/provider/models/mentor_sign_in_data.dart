class MentorSignInData {
  final String countryCode;
  final String phone;

  MentorSignInData({required this.countryCode, required this.phone});

  MentorSignInData copyWith({
    String? countryCode,
    String? phone,
  }) {
    return MentorSignInData(
        countryCode: countryCode ?? this.countryCode,
        phone: phone ?? this.countryCode);
  }
}
