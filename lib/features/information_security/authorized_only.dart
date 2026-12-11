import 'package:flutter/material.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'access_control.dart';

/// Guards sensitive medical record widgets so only verified roles with active
/// consent can view protected healthcare content.
class AuthorizedOnly extends StatelessWidget {
  final AccessContext accessContext;
  final SecurityPermission requiredPermission;
  final Widget child;
  final Widget? fallback;
  final VoidCallback? onRequestAccess;

  const AuthorizedOnly({
    super.key,
    required this.accessContext,
    required this.requiredPermission,
    required this.child,
    this.fallback,
    this.onRequestAccess,
  });

  @override
  Widget build(BuildContext context) {
    final authorized = AccessControl.isAuthorized(
      context: accessContext,
      permission: requiredPermission,
    );

    if (authorized) {
      return child;
    }

    if (fallback != null) {
      return fallback!;
    }

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: aarogyaCardDecoration(),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: AarogyaColors.dangerBg,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Icon(
              Icons.lock_outline_rounded,
              color: AarogyaColors.dangerText,
              size: 28,
            ),
          ),
          const SizedBox(height: 14),
          const Text(
            'Authorized Access Required',
            style: TextStyle(
              fontSize: 17,
              fontWeight: FontWeight.bold,
              color: AarogyaColors.dark,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            accessContext.hasPatientConsent
                ? 'Your current role (${accessContext.role.displayName}) does not have permission for "${requiredPermission.title}".'
                : 'Patient consent for sharing protected medical records is currently paused.',
            textAlign: TextAlign.center,
            style: const TextStyle(
              fontSize: 13.5,
              color: AarogyaColors.grey,
              height: 1.45,
            ),
          ),
          if (onRequestAccess != null) ...[
            const SizedBox(height: 14),
            OutlinedButton.icon(
              onPressed: onRequestAccess,
              icon: const Icon(Icons.verified_user_outlined, size: 18),
              label: const Text('Review Consent Settings'),
              style: OutlinedButton.styleFrom(
                foregroundColor: AarogyaColors.blue,
                side: const BorderSide(color: AarogyaColors.blue),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
