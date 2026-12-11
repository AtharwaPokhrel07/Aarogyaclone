import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:aarogya/model/healthcare_models.dart';
import 'package:aarogya/view/shared/aarogya_theme.dart';
import 'package:aarogya/viewmodel/app_state_viewmodel.dart';

class DoctorReviewsScreen extends StatefulWidget {
  final DoctorModel? doctor;
  final bool openMyHistory;

  const DoctorReviewsScreen({
    super.key,
    this.doctor,
    this.openMyHistory = false,
  });

  @override
  State<DoctorReviewsScreen> createState() => _DoctorReviewsScreenState();
}

class _DoctorReviewsScreenState extends State<DoctorReviewsScreen> {
  late int _tabIndex;
  int _selectedRating = 5;
  final _commentController = TextEditingController();
  final _formKey = GlobalKey<FormState>();

  @override
  void initState() {
    super.initState();
    _tabIndex = (widget.openMyHistory || widget.doctor == null) ? 1 : 0;
  }

  @override
  void dispose() {
    _commentController.dispose();
    super.dispose();
  }

  void _submitReview(DoctorModel doctor) {
    if (!_formKey.currentState!.validate()) return;
    context.read<AppStateViewModel>().addDoctorReview(
          doctor: doctor,
          rating: _selectedRating,
          comment: _commentController.text,
        );
    _commentController.clear();
    setState(() => _selectedRating = 5);
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Thank you! Your review has been posted.')),
    );
  }

  Widget _segmentButton(int index, String label) {
    final selected = _tabIndex == index;
    return Expanded(
      child: GestureDetector(
        onTap: () => setState(() => _tabIndex = index),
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
    final state = context.watch<AppStateViewModel>();
    final liveDoctor = widget.doctor != null
        ? (state.getDoctorById(widget.doctor!.id) ?? widget.doctor!)
        : null;
    final doctorReviews = liveDoctor != null
        ? state.reviewsForDoctor(liveDoctor.id)
        : const <DoctorReviewModel>[];
    final myReviews = state.myReviewHistory;

    return Scaffold(
      backgroundColor: AarogyaColors.background,
      appBar: AppBar(
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.white,
        elevation: 0,
        centerTitle: true,
        title: Text(
          liveDoctor != null ? 'Ratings & Reviews' : 'My Review History',
          style: const TextStyle(
            color: AarogyaColors.dark,
            fontWeight: FontWeight.bold,
            fontSize: 20,
          ),
        ),
        iconTheme: const IconThemeData(color: AarogyaColors.dark),
      ),
      body: Column(
        children: [
          if (liveDoctor != null)
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 10),
              child: Container(
                padding: const EdgeInsets.all(4),
                decoration: aarogyaCardDecoration(radius: 15),
                child: Row(
                  children: [
                    _segmentButton(0, 'Doctor Reviews'),
                    _segmentButton(1, 'My Reviews (${myReviews.length})'),
                  ],
                ),
              ),
            ),
          Expanded(
            child: _tabIndex == 0 && liveDoctor != null
                ? ListView(
                    padding: const EdgeInsets.all(16),
                    children: [
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: aarogyaCardDecoration(),
                        child: Row(
                          children: [
                            Column(
                              children: [
                                Text(
                                  '${liveDoctor.rating}',
                                  style: const TextStyle(
                                    fontSize: 34,
                                    fontWeight: FontWeight.bold,
                                    color: AarogyaColors.dark,
                                  ),
                                ),
                                Row(
                                  children: List.generate(
                                    5,
                                    (i) => Icon(
                                      i < liveDoctor.rating.round()
                                          ? Icons.star_rounded
                                          : Icons.star_outline_rounded,
                                      size: 16,
                                      color: const Color(0xFFF5AB35),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 4),
                                Text(
                                  '${liveDoctor.reviews} reviews',
                                  style: const TextStyle(
                                    fontSize: 12,
                                    color: AarogyaColors.grey,
                                  ),
                                ),
                              ],
                            ),
                            const SizedBox(width: 20),
                            Expanded(
                              child: Column(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Text(
                                    liveDoctor.name,
                                    style: const TextStyle(
                                      fontSize: 16.5,
                                      fontWeight: FontWeight.bold,
                                      color: AarogyaColors.dark,
                                    ),
                                  ),
                                  const SizedBox(height: 3),
                                  Text(
                                    liveDoctor.specialty,
                                    style: const TextStyle(
                                      fontSize: 13.5,
                                      color: AarogyaColors.teal,
                                      fontWeight: FontWeight.w600,
                                    ),
                                  ),
                                  const SizedBox(height: 4),
                                  Text(
                                    liveDoctor.hospital,
                                    style: const TextStyle(
                                      fontSize: 12.5,
                                      color: AarogyaColors.grey,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      Container(
                        padding: const EdgeInsets.all(18),
                        decoration: aarogyaCardDecoration(),
                        child: Form(
                          key: _formKey,
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              const Text(
                                'Write a Review',
                                style: TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                  color: AarogyaColors.dark,
                                ),
                              ),
                              const SizedBox(height: 10),
                              Row(
                                children: List.generate(5, (index) {
                                  final star = index + 1;
                                  return IconButton(
                                    onPressed: () =>
                                        setState(() => _selectedRating = star),
                                    icon: Icon(
                                      star <= _selectedRating
                                          ? Icons.star_rounded
                                          : Icons.star_border_rounded,
                                      color: const Color(0xFFF5AB35),
                                      size: 30,
                                    ),
                                    padding: EdgeInsets.zero,
                                    constraints: const BoxConstraints(
                                      minWidth: 36,
                                      minHeight: 36,
                                    ),
                                  );
                                }),
                              ),
                              const SizedBox(height: 10),
                              TextFormField(
                                controller: _commentController,
                                maxLines: 3,
                                decoration: InputDecoration(
                                  hintText:
                                      'Share your consultation experience...',
                                  filled: true,
                                  fillColor: AarogyaColors.background,
                                  enabledBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: AarogyaColors.border,
                                    ),
                                  ),
                                  focusedBorder: OutlineInputBorder(
                                    borderRadius: BorderRadius.circular(12),
                                    borderSide: const BorderSide(
                                      color: AarogyaColors.teal,
                                    ),
                                  ),
                                ),
                                validator: (v) =>
                                    (v == null || v.trim().length < 5)
                                        ? 'Please write at least 5 characters'
                                        : null,
                              ),
                              const SizedBox(height: 12),
                              SizedBox(
                                width: double.infinity,
                                height: 46,
                                child: ElevatedButton(
                                  onPressed: () => _submitReview(liveDoctor),
                                  style: ElevatedButton.styleFrom(
                                    backgroundColor: AarogyaColors.teal,
                                    foregroundColor: Colors.white,
                                    elevation: 0,
                                    shape: RoundedRectangleBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                  child: const Text(
                                    'Submit Review',
                                    style: TextStyle(fontWeight: FontWeight.w600),
                                  ),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                      const SizedBox(height: 18),
                      const Text(
                        'Patient Feedback',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: AarogyaColors.dark,
                        ),
                      ),
                      const SizedBox(height: 10),
                      if (doctorReviews.isEmpty)
                        Container(
                          padding: const EdgeInsets.all(18),
                          decoration: aarogyaCardDecoration(),
                          child: const Text(
                            'Be the first to review this specialist.',
                            style: TextStyle(color: AarogyaColors.grey),
                          ),
                        )
                      else
                        ...doctorReviews.map(_buildReviewCard),
                    ],
                  )
                : myReviews.isEmpty
                    ? const Center(
                        child: Text(
                          'You have not submitted any doctor reviews yet.',
                          style: TextStyle(color: AarogyaColors.grey),
                        ),
                      )
                    : ListView.separated(
                        padding: const EdgeInsets.all(16),
                        itemCount: myReviews.length,
                        separatorBuilder: (_, _) => const SizedBox(height: 12),
                        itemBuilder: (_, index) =>
                            _buildReviewCard(myReviews[index], showDoctor: true),
                      ),
          ),
        ],
      ),
    );
  }

  Widget _buildReviewCard(
    DoctorReviewModel review, {
    bool showDoctor = false,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: aarogyaCardDecoration(),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Expanded(
                child: Text(
                  showDoctor ? review.doctorName : review.patientName,
                  style: const TextStyle(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: AarogyaColors.dark,
                  ),
                ),
              ),
              Text(
                review.dateLabel,
                style: const TextStyle(fontSize: 12, color: AarogyaColors.grey),
              ),
            ],
          ),
          const SizedBox(height: 4),
          Row(
            children: List.generate(
              5,
              (i) => Icon(
                i < review.rating
                    ? Icons.star_rounded
                    : Icons.star_border_rounded,
                size: 16,
                color: const Color(0xFFF5AB35),
              ),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            review.comment,
            style: const TextStyle(
              fontSize: 13.5,
              color: AarogyaColors.dark,
              height: 1.45,
            ),
          ),
        ],
      ),
    );
  }
}
