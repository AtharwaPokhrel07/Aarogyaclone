import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/app_role.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class DoctorChatScreen extends StatefulWidget {
  final String doctorId;
  final String peerTitle;
  final String peerSubtitle;

  const DoctorChatScreen({
    super.key,
    required this.doctorId,
    required this.peerTitle,
    required this.peerSubtitle,
  });

  @override
  State<DoctorChatScreen> createState() => _DoctorChatScreenState();
}

class _DoctorChatScreenState extends State<DoctorChatScreen> {
  final _messageController = TextEditingController();
  final _scrollController = ScrollController();

  static const List<String> _patientQuickReplies = [
    'Clarify medication dosage',
    'Uploaded my latest lab report',
    'When should I book follow-up?',
  ];

  static const List<String> _doctorQuickReplies = [
    'Continue prescribed dose for 5 days',
    'Please bring your BP log next visit',
    'Your lab results look stable',
  ];

  @override
  void dispose() {
    _messageController.dispose();
    _scrollController.dispose();
    super.dispose();
  }

  void _send(bool isPatient, [String? preset]) {
    final text = preset ?? _messageController.text.trim();
    if (text.isEmpty) return;

    context.read<AppStateViewModel>().sendChatMessage(
          doctorId: widget.doctorId,
          text: text,
          isFromPatient: isPatient,
        );
    if (preset == null) {
      _messageController.clear();
    }
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent + 80,
          duration: const Duration(milliseconds: 220),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final state = context.watch<AppStateViewModel>();
    final isPatient = (state.currentRole ?? AppRole.patient) == AppRole.patient;
    final messages = state.messagesForDoctor(widget.doctorId);
    final quickReplies = isPatient ? _patientQuickReplies : _doctorQuickReplies;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
        title: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.peerTitle,
              style: const TextStyle(
                color: AarogyaColors.dark,
                fontWeight: FontWeight.bold,
                fontSize: 17,
              ),
            ),
            Text(
              widget.peerSubtitle,
              style: const TextStyle(
                color: AarogyaColors.teal,
                fontSize: 12,
                fontWeight: FontWeight.w500,
              ),
            ),
          ],
        ),
      ),
      body: Column(
        children: [
          Container(
            width: double.infinity,
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
            color: AarogyaColors.lightBlue,
            child: const Row(
              children: [
                Icon(
                  Icons.verified_user_outlined,
                  size: 16,
                  color: AarogyaColors.blue,
                ),
                SizedBox(width: 8),
                Expanded(
                  child: Text(
                    'Post-consultation care thread. For medical emergencies, call emergency services or visit a 24/7 ER.',
                    style: TextStyle(fontSize: 11.5, color: AarogyaColors.grey),
                  ),
                ),
              ],
            ),
          ),
          Expanded(
            child: messages.isEmpty
                ? const Center(
                    child: Padding(
                      padding: EdgeInsets.all(24),
                      child: Text(
                        'Start a follow-up message regarding prescriptions, reports, or visit preparation.',
                        textAlign: TextAlign.center,
                        style: TextStyle(color: AarogyaColors.grey),
                      ),
                    ),
                  )
                : ListView.builder(
                    controller: _scrollController,
                    padding: const EdgeInsets.all(16),
                    itemCount: messages.length,
                    itemBuilder: (context, index) {
                      final msg = messages[index];
                      final isMe = msg.isFromPatient == isPatient;
                      return Align(
                        alignment:
                            isMe ? Alignment.centerRight : Alignment.centerLeft,
                        child: Container(
                          constraints: BoxConstraints(
                            maxWidth: MediaQuery.of(context).size.width * 0.78,
                          ),
                          margin: const EdgeInsets.only(bottom: 12),
                          padding: const EdgeInsets.symmetric(
                            horizontal: 14,
                            vertical: 12,
                          ),
                          decoration: BoxDecoration(
                            color: isMe ? AarogyaColors.blue : Colors.white,
                            borderRadius: BorderRadius.only(
                              topLeft: const Radius.circular(16),
                              topRight: const Radius.circular(16),
                              bottomLeft: Radius.circular(isMe ? 16 : 4),
                              bottomRight: Radius.circular(isMe ? 4 : 16),
                            ),
                            border: isMe
                                ? null
                                : Border.all(color: AarogyaColors.border),
                          ),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                msg.text,
                                style: TextStyle(
                                  fontSize: 14,
                                  color: isMe
                                      ? Colors.white
                                      : AarogyaColors.dark,
                                  height: 1.4,
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                msg.timestampLabel,
                                style: TextStyle(
                                  fontSize: 10.5,
                                  color: isMe
                                      ? Colors.white.withAlpha(200)
                                      : AarogyaColors.grey,
                                ),
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
          ),
          SizedBox(
            height: 40,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: const EdgeInsets.symmetric(horizontal: 14),
              itemCount: quickReplies.length,
              separatorBuilder: (_, _) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final chip = quickReplies[index];
                return ActionChip(
                  label: Text(chip),
                  backgroundColor: Colors.white,
                  side: const BorderSide(color: AarogyaColors.border),
                  labelStyle: const TextStyle(
                    fontSize: 12,
                    color: AarogyaColors.dark,
                  ),
                  onPressed: () => _send(isPatient, chip),
                );
              },
            ),
          ),
          const SizedBox(height: 8),
          Container(
            decoration: const BoxDecoration(
              color: Colors.white,
              border: Border(top: BorderSide(color: AarogyaColors.border)),
            ),
            child: SafeArea(
              top: false,
              child: Padding(
                padding: const EdgeInsets.fromLTRB(14, 10, 14, 10),
                child: Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _messageController,
                        textInputAction: TextInputAction.send,
                        onSubmitted: (_) => _send(isPatient),
                        decoration: InputDecoration(
                          hintText: 'Write a message...',
                          hintStyle: const TextStyle(
                            color: AarogyaColors.grey,
                            fontSize: 14,
                          ),
                          filled: true,
                          fillColor: AarogyaColors.background,
                          contentPadding: const EdgeInsets.symmetric(
                            horizontal: 16,
                            vertical: 12,
                          ),
                          enabledBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: AarogyaColors.border,
                            ),
                          ),
                          focusedBorder: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(24),
                            borderSide: const BorderSide(
                              color: AarogyaColors.teal,
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(width: 10),
                    CircleAvatar(
                      radius: 22,
                      backgroundColor: AarogyaColors.teal,
                      child: IconButton(
                        onPressed: () => _send(isPatient),
                        icon: const Icon(
                          Icons.send_rounded,
                          color: Colors.white,
                          size: 20,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
