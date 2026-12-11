import 'package:flutter/material.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'consent_repository.dart';
import 'privacy_policy_screen.dart';

class ConsentScreen extends StatefulWidget {
  const ConsentScreen({super.key});

  @override
  State<ConsentScreen> createState() => _ConsentScreenState();
}

class _ConsentScreenState extends State<ConsentScreen> {
  final ConsentRepository _repository = ConsentRepository.instance;
  int _activeTab = 0;

  Widget _segmentButton(int index, String label) {
    final selected = _activeTab == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _activeTab = index),
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 11),
          decoration: BoxDecoration(
            color: selected ? AarogyaColors.blue : Colors.transparent,
            borderRadius: BorderRadius.circular(12),
          ),
          child: Text(
            label,
            textAlign: TextAlign.center,
            style: TextStyle(
              fontSize: 13.5,
              fontWeight: FontWeight.w600,
              color: selected ? Colors.white : AarogyaColors.grey,
            ),
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final prefs = _repository.preferences;
    final history = _repository.history;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Consent Management',
          style: TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
            child: Container(
              padding: const EdgeInsets.all(4),
              decoration: aarogyaCardDecoration(radius: 15),
              child: Row(
                children: [
                  _segmentButton(0, 'Consent Settings'),
                  _segmentButton(1, 'Consent History'),
                ],
              ),
            ),
          ),
          Expanded(
            child: _activeTab == 0
                ? ListView(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: aarogyaCardDecoration(
                          color: AarogyaColors.lightBlue,
                          borderColor: AarogyaColors.blue.withAlpha(60),
                        ),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Icon(
                              Icons.verified_user_outlined,
                              color: AarogyaColors.blue,
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'Control Your Health Data',
                                    style: TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.bold,
                                      color: AarogyaColors.dark,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  const Text(
                                    'Changes apply immediately to doctor record sharing and emergency visibility.',
                                    style: TextStyle(
                                      fontSize: 12.5,
                                      color: AarogyaColors.grey,
                                      height: 1.4,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  GestureDetector(
                                    onTap: () {
                                      Navigator.push(
                                        context,
                                        MaterialPageRoute(
                                          builder: (_) =>
                                              const PrivacyPolicyScreen(),
                                        ),
                                      );
                                    },
                                    child: const Text(
                                      'Read Full Privacy Policy →',
                                      style: TextStyle(
                                        fontSize: 12.5,
                                        fontWeight: FontWeight.w600,
                                        color: AarogyaColors.blue,
                                      ),
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 14),
                      ...prefs.map(
                        (pref) => Container(
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.all(14),
                          decoration: aarogyaCardDecoration(),
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Expanded(
                                          child: Text(
                                            pref.title,
                                            style: const TextStyle(
                                              fontSize: 15,
                                              fontWeight: FontWeight.bold,
                                              color: AarogyaColors.dark,
                                            ),
                                          ),
                                        ),
                                        if (pref.isRequired)
                                          Container(
                                            padding: const EdgeInsets.symmetric(
                                              horizontal: 8,
                                              vertical: 3,
                                            ),
                                            decoration: BoxDecoration(
                                              color: AarogyaColors.lightTeal,
                                              borderRadius:
                                                  BorderRadius.circular(6),
                                            ),
                                            child: const Text(
                                              'Required',
                                              style: TextStyle(
                                                fontSize: 11,
                                                fontWeight: FontWeight.w600,
                                                color: AarogyaColors.successText,
                                              ),
                                            ),
                                          ),
                                      ],
                                    ),
                                    const SizedBox(height: 6),
                                    Text(
                                      pref.description,
                                      style: const TextStyle(
                                        fontSize: 13,
                                        color: AarogyaColors.grey,
                                        height: 1.4,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const SizedBox(width: 10),
                              Switch(
                                value: pref.isGranted,
                                activeThumbColor: AarogyaColors.teal,
                                onChanged: pref.isRequired
                                    ? null
                                    : (value) {
                                        setState(() {
                                          _repository.updateConsent(
                                            pref.key,
                                            value,
                                          );
                                        });
                                        ScaffoldMessenger.of(context)
                                            .showSnackBar(
                                          SnackBar(
                                            content: Text(
                                              value
                                                  ? 'Consent enabled: ${pref.title}'
                                                  : 'Consent revoked: ${pref.title}',
                                            ),
                                          ),
                                        );
                                      },
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  )
                : ListView.separated(
                    padding: const EdgeInsets.fromLTRB(16, 4, 16, 24),
                    itemCount: history.length,
                    separatorBuilder: (_, _) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final item = history[index];
                      return Container(
                        padding: const EdgeInsets.all(16),
                        decoration: aarogyaCardDecoration(),
                        child: Row(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Container(
                              width: 40,
                              height: 40,
                              decoration: BoxDecoration(
                                color: item.granted
                                    ? AarogyaColors.lightTeal
                                    : AarogyaColors.dangerBg,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Icon(
                                item.granted
                                    ? Icons.check_circle_outline
                                    : Icons.remove_circle_outline,
                                color: item.granted
                                    ? AarogyaColors.successText
                                    : AarogyaColors.dangerText,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    item.consentTitle,
                                    style: const TextStyle(
                                      fontSize: 14.5,
                                      fontWeight: FontWeight.bold,
                                      color: AarogyaColors.dark,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    item.note,
                                    style: const TextStyle(
                                      fontSize: 13,
                                      color: AarogyaColors.grey,
                                    ),
                                  ),
                                  const SizedBox(height: 6),
                                  Row(
                                    children: [
                                      Text(
                                        item.granted ? 'Granted' : 'Revoked',
                                        style: TextStyle(
                                          fontSize: 12,
                                          fontWeight: FontWeight.w600,
                                          color: item.granted
                                              ? AarogyaColors.successText
                                              : AarogyaColors.dangerText,
                                        ),
                                      ),
                                      const SizedBox(width: 8),
                                      Text(
                                        '· ${item.timestampLabel}',
                                        style: const TextStyle(
                                          fontSize: 12,
                                          color: AarogyaColors.grey,
                                        ),
                                      ),
                                    ],
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      );
                    },
                  ),
          ),
        ],
      ),
    );
  }
}
