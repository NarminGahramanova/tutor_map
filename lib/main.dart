import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import 'package:tutotmap/src/app/app_widgets.dart';
import 'package:tutotmap/src/feature/auth/role_mentor/sigin/provider/mentor_sign_in_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => MentorSignInProvider()),
      ],
      child: const AppInit(),
    ),
  );
}


