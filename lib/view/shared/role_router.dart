import 'package:flutter/material.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/view/body/home_screen.dart';
import 'package:aarogya/view/doctor/doctor_dashboard_screen.dart';

/// Central role-based destination resolver ensuring patients always enter
/// the existing Patient Homepage (`HomePage`) and doctors always enter
/// the separate `DoctorDashboardScreen`.
Widget buildDashboardForRole(AppRole role) {
  return switch (role) {
    AppRole.patient => const HomePage(),
    AppRole.doctor => const DoctorDashboardScreen(),
  };
}

void navigateToRoleDashboard(BuildContext context, AppRole role) {
  Navigator.of(context).pushAndRemoveUntil(
    MaterialPageRoute(builder: (_) => buildDashboardForRole(role)),
    (route) => false,
  );
}
