
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';
import 'login_screen.dart';

class RecoveryCodeScreen extends StatefulWidget {
  final String? recoveryMethod;
  final String? destination;

  const RecoveryCodeScreen({
    super.key,
    this.recoveryMethod,
    this.destination,
  });

  @override
  State<RecoveryCodeScreen> createState() =>
      _RecoveryCodeScreenState();
}

class _RecoveryCodeScreenState
    extends State<RecoveryCodeScreen> {
  final Color teal = const Color(0xFF30B8AD);
  final Color navy = const Color(0xFF141B2D);
  final Color grey = const Color(0xFF687B98);

  final List<TextEditingController> controllers =
  List.generate(
    6,
        (index) => TextEditingController(),
  );

  final List<FocusNode> focusNodes =
  List.generate(
    6,
        (index) => FocusNode(),
  );

  @override
  void dispose() {
    for (var controller in controllers) {
      controller.dispose();
    }

    for (var node in focusNodes) {
      node.dispose();
    }

    super.dispose();
  }

  void _showResetPasswordDialog() {
    final newPassController = TextEditingController();
    final confirmPassController = TextEditingController();
    final formKey = GlobalKey<FormState>();

    showDialog(
      context: context,
      builder: (dialogContext) => AlertDialog(
        backgroundColor: Colors.white,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(18),
        ),
        title: Text(
          'Create New Password',
          style: TextStyle(
            color: navy,
            fontWeight: FontWeight.bold,
          ),
        ),
        content: Form(
          key: formKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: newPassController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'New Password',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => (val == null || val.length < 6)
                    ? 'Minimum 6 characters required'
                    : null,
              ),
              const SizedBox(height: 12),
              TextFormField(
                controller: confirmPassController,
                obscureText: true,
                decoration: const InputDecoration(
                  labelText: 'Confirm Password',
                  border: OutlineInputBorder(),
                ),
                validator: (val) => val != newPassController.text
                    ? 'Passwords do not match'
                    : null,
              ),
            ],
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(dialogContext),
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              if (!formKey.currentState!.validate()) return;
              if (widget.destination != null) {
                context.read<AppStateViewModel>().resetPasswordForIdentifier(
                      widget.destination!,
                      newPassController.text,
                    );
              }
              Navigator.pop(dialogContext);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(
                  content: Text(
                    'Password reset successful. Please log in with your new password.',
                  ),
                ),
              );
              Navigator.of(context).pushAndRemoveUntil(
                MaterialPageRoute(builder: (_) => const LoginPage()),
                (route) => false,
              );
            },
            style: ElevatedButton.styleFrom(
              backgroundColor: teal,
              foregroundColor: Colors.white,
              elevation: 0,
            ),
            child: const Text('Reset Password'),
          ),
        ],
      ),
    );
  }

  void verifyCode() {
    String code = '';

    for (var controller in controllers) {
      code += controller.text;
    }

    if (code.length != 6) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(
          content: Text('Please enter all 6 digits'),
        ),
      );
      return;
    }

    _showResetPasswordDialog();
  }

  Widget otpBox(int index) {
    return Expanded(
      child: Padding(
        padding: EdgeInsets.only(
          right: index == 5 ? 0 : 8,
        ),
        child: SizedBox(
          height: 59,
          child: TextField(
            controller: controllers[index],
            focusNode: focusNodes[index],
            textAlign: TextAlign.center,
            keyboardType: TextInputType.number,
            maxLength: 1,
            inputFormatters: [
              FilteringTextInputFormatter.digitsOnly,
            ],
            decoration: InputDecoration(
              counterText: '',
              hintText: '-',
              hintStyle: const TextStyle(fontSize: 24),
              contentPadding: EdgeInsets.zero,
              border: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
              ),
              focusedBorder: OutlineInputBorder(
                borderRadius: BorderRadius.circular(10),
                borderSide: BorderSide(
                  color: teal,
                  width: 2,
                ),
              ),
            ),
            onChanged: (value) {
              if (value.isNotEmpty && index < 5) {
                FocusScope.of(context).requestFocus(
                  focusNodes[index + 1],
                );
              }

              if (value.isEmpty && index > 0) {
                FocusScope.of(context).requestFocus(
                  focusNodes[index - 1],
                );
              }

              if (value.isNotEmpty && index == 5) {
                FocusScope.of(context).unfocus();
              }
            },
          ),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    bool keyboardOpen =
        MediaQuery.of(context).viewInsets.bottom > 0;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
      ),
      body: SafeArea(
        child: SingleChildScrollView(
          child: SizedBox(
            height: keyboardOpen
                ? 650
                : MediaQuery.of(context).size.height -
                MediaQuery.of(context).padding.top -
                MediaQuery.of(context).padding.bottom -
                kToolbarHeight,
            child: Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: Column(
                children: [
                  const Spacer(flex: 3),

                  Image.asset(
                    'assets/images/recovery_lock.png',
                    width: 140,
                    height: 148,
                  ),

                  const SizedBox(height: 5),

                  Text(
                    'Recovery Code',
                    style: TextStyle(
                      fontSize: 26,
                      fontWeight: FontWeight.bold,
                      color: navy,
                    ),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Enter the 6-digit recovery code sent to your selected email or phone.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 15,
                      color: grey,
                      height: 1.5,
                    ),
                  ),

                  const SizedBox(height: 30),

                  Row(
                    children: List.generate(
                      6,
                          (index) => otpBox(index),
                    ),
                  ),

                  const SizedBox(height: 20),

                  Wrap(
                    alignment: WrapAlignment.center,
                    spacing: 5,
                    children: [
                      Text(
                        "Didn't receive the code?",
                        style: TextStyle(
                          fontSize: 14,
                          color: grey,
                        ),
                      ),
                      GestureDetector(
                        onTap: () {
                          final target = widget.destination ?? 'your selected contact';
                          ScaffoldMessenger.of(context).showSnackBar(
                            SnackBar(
                              content: Text(
                                'A new recovery code has been sent to $target',
                              ),
                            ),
                          );
                        },
                        child: Text(
                          'Resend Code',
                          style: TextStyle(
                            fontSize: 14,
                            fontWeight: FontWeight.bold,
                            color: teal,
                          ),
                        ),
                      ),
                    ],
                  ),

                  const SizedBox(height: 25),

                  SizedBox(
                    width: double.infinity,
                    height: 53,
                    child: ElevatedButton(
                      onPressed: verifyCode,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: teal,
                        foregroundColor: Colors.white,
                        shape: RoundedRectangleBorder(
                          borderRadius:
                          BorderRadius.circular(11),
                        ),
                      ),
                      child: const Text(
                        'Verify Code',
                        style: TextStyle(
                          fontSize: 21,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                    ),
                  ),

                  const Spacer(flex: 4),

                  Container(
                    width: 28,
                    height: 3,
                    color: const Color(0xFF2196E8),
                  ),

                  const SizedBox(height: 12),

                  Text(
                    'Your account security is important to us.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 12,
                      color: grey,
                    ),
                  ),

                  const SizedBox(height: 20),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
