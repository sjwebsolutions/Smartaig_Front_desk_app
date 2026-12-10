import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../view_models/get_x/admission_status_controller.dart';

class AdmissionRegistrationDetailScreen extends StatefulWidget {
  final int registrationId;

  const AdmissionRegistrationDetailScreen({
    super.key,
    required this.registrationId,
  });

  @override
  State<AdmissionRegistrationDetailScreen> createState() => _AdmissionRegistrationDetailScreenState();
}

class _AdmissionRegistrationDetailScreenState extends State<AdmissionRegistrationDetailScreen> {
  late final AdmissionStatusController _controller;

  @override
  void initState() {
    super.initState();
    _controller = Get.isRegistered<AdmissionStatusController>()
        ? Get.find<AdmissionStatusController>()
        : Get.put(AdmissionStatusController());

    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.fetchAdmissionRegistrationDetail(widget.registrationId);
    });
  }

  Future<void> _makePhoneCall(String phoneNumber) async {
    final Uri launchUri = Uri(
      scheme: 'tel',
      path: phoneNumber,
    );
    if (await canLaunchUrl(launchUri)) {
      await launchUrl(launchUri);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        width: double.infinity,
        height: double.infinity,
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFFD1E9FF), // Light Blue
              Color(0xFFE9D5FF), // Light Purple
            ],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Top App Bar
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                child: Row(
                  children: [
                    IconButton(
                      constraints: const BoxConstraints(minWidth: 30, minHeight: 30),
                      padding: EdgeInsets.zero,
                      icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF2C3E50), size: 18),
                      style: IconButton.styleFrom(
                        backgroundColor: Colors.white,
                        shape: const CircleBorder(),
                        elevation: 2,
                        shadowColor: Colors.black12,
                        tapTargetSize: MaterialTapTargetSize.shrinkWrap,
                      ),
                      onPressed: () => Get.back(),
                      tooltip: 'Back',
                    ),
                    Expanded(
                      child: Center(
                        child: Text(
                          'REGISTRATION DETAILS',
                          style: GoogleFonts.poppins(
                            fontSize: 16,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2C3E50),
                            letterSpacing: 1.1,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // Spacer
                  ],
                ),
              ),

              // Main Body Content
              Expanded(
                child: Obx(() {
                  if (_controller.isDetailLoading.value) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  if (_controller.detailErrorMessage.value.isNotEmpty) {
                    return Center(
                      child: Padding(
                        padding: const EdgeInsets.all(20),
                        child: Column(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            const Icon(Icons.error_outline_rounded, size: 44, color: Color(0xFFDC2626)),
                            const SizedBox(height: 10),
                            Text(
                              _controller.detailErrorMessage.value,
                              style: GoogleFonts.poppins(color: const Color(0xFFDC2626), fontSize: 13),
                              textAlign: TextAlign.center,
                            ),
                            const SizedBox(height: 14),
                            ElevatedButton(
                              onPressed: () => _controller.fetchAdmissionRegistrationDetail(widget.registrationId),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: const Color(0xFF4F46E5),
                                foregroundColor: Colors.white,
                              ),
                              child: const Text('Retry'),
                            ),
                          ],
                        ),
                      ),
                    );
                  }

                  final data = _controller.registrationDetail.value;
                  if (data == null) {
                    return Center(
                      child: Text(
                        'No registration detail found.',
                        style: GoogleFonts.poppins(color: const Color(0xFF64748B)),
                      ),
                    );
                  }

                  final className = data.classInfo?.name;
                  final streamName = data.streamInfo?.name;
                  String classDisplay = className ?? 'N/A';
                  if (streamName != null && streamName.isNotEmpty) {
                    classDisplay = '$classDisplay ($streamName)';
                  }

                  final feeSummary = data.feeSummary;

                  return RefreshIndicator(
                    onRefresh: () => _controller.fetchAdmissionRegistrationDetail(widget.registrationId),
                    child: SingleChildScrollView(
                      physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          // 1. Student Basic Profile Card
                          Container(
                            padding: const EdgeInsets.all(16),
                            decoration: BoxDecoration(
                              color: Colors.white,
                              borderRadius: BorderRadius.circular(16),
                              boxShadow: [
                                BoxShadow(
                                  color: Colors.black.withValues(alpha: 0.04),
                                  blurRadius: 10,
                                  offset: const Offset(0, 3),
                                ),
                              ],
                            ),
                            child: Column(
                              children: [
                                Row(
                                  children: [
                                    // Square Student Image
                                    ClipRRect(
                                      borderRadius: BorderRadius.circular(14),
                                      child: Container(
                                        width: 68,
                                        height: 68,
                                        decoration: BoxDecoration(
                                          color: const Color(0xFFEEF2FF),
                                          borderRadius: BorderRadius.circular(14),
                                          border: Border.all(color: const Color(0xFFC7D2FE), width: 1.2),
                                        ),
                                        child: data.studentImageUrl != null && data.studentImageUrl!.isNotEmpty
                                            ? Image.network(
                                                data.studentImageUrl!,
                                                fit: BoxFit.cover,
                                                errorBuilder: (context, error, stackTrace) => const Icon(
                                                  Icons.person_rounded,
                                                  color: Color(0xFF4F46E5),
                                                  size: 36,
                                                ),
                                              )
                                            : const Icon(
                                                Icons.person_rounded,
                                                color: Color(0xFF4F46E5),
                                                size: 36,
                                              ),
                                      ),
                                    ),
                                    const SizedBox(width: 14),

                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment: CrossAxisAlignment.start,
                                        children: [
                                          Row(
                                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                            children: [
                                              _buildBadge(
                                                text: data.refNumber ?? 'AE-#',
                                                bgColor: const Color(0xFFEEF2FF),
                                                borderColor: const Color(0xFFC7D2FE),
                                                textColor: const Color(0xFF4F46E5),
                                              ),
                                              _buildBadge(
                                                text: (data.registrationStatus ?? 'REGISTERED').toUpperCase(),
                                                bgColor: const Color(0xFFECFDF5),
                                                borderColor: const Color(0xFFA7F3D0),
                                                textColor: const Color(0xFF059669),
                                              ),
                                            ],
                                          ),
                                          const SizedBox(height: 6),
                                          Text(
                                            data.fullName ?? 'N/A',
                                            style: GoogleFonts.poppins(
                                              fontSize: 16,
                                              fontWeight: FontWeight.bold,
                                              color: const Color(0xFF0F172A),
                                            ),
                                          ),
                                          if (data.sessionYear != null && data.sessionYear!.isNotEmpty)
                                            Text(
                                              'Session: ${data.sessionYear}',
                                              style: GoogleFonts.poppins(
                                                fontSize: 12,
                                                color: const Color(0xFF64748B),
                                              ),
                                            ),
                                        ],
                                      ),
                                    ),
                                  ],
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 12),

                          // 2. Personal & Academic Info
                          _buildSectionContainer(
                            title: 'Academic & Personal Details',
                            icon: Icons.school_rounded,
                            children: [
                              _buildDetailRow('Class & Stream', classDisplay),
                              _buildDetailRow('Gender', (data.gender ?? 'N/A').toUpperCase()),
                              _buildDetailRow('Date of Birth', data.dob ?? 'N/A'),
                              _buildDetailRow('Test Mode', (data.testMode ?? 'N/A').toUpperCase()),
                              _buildDetailRow('Result Status', (data.resultStatus ?? 'PENDING').toUpperCase()),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // 3. Parent & Contact Details
                          _buildSectionContainer(
                            title: 'Parent & Contact Details',
                            icon: Icons.family_restroom_rounded,
                            children: [
                              _buildDetailRow('Father Name', data.fatherName ?? 'N/A'),
                              if (data.fatherMobile != null && data.fatherMobile!.isNotEmpty)
                                Padding(
                                  padding: const EdgeInsets.symmetric(vertical: 4),
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                    children: [
                                      Text(
                                        'Father Mobile',
                                        style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF64748B)),
                                      ),
                                      InkWell(
                                        onTap: () => _makePhoneCall(data.fatherMobile!),
                                        child: Row(
                                          children: [
                                            const Icon(Icons.phone_rounded, size: 14, color: Color(0xFF16A34A)),
                                            const SizedBox(width: 4),
                                            Text(
                                              data.fatherMobile!,
                                              style: GoogleFonts.poppins(
                                                fontSize: 12.5,
                                                fontWeight: FontWeight.bold,
                                                color: const Color(0xFF2563EB),
                                                decoration: TextDecoration.underline,
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ],
                                  ),
                                )
                              else
                                _buildDetailRow('Father Mobile', 'N/A'),
                              _buildDetailRow('Mother Name', data.motherName ?? 'N/A'),
                              _buildDetailRow('Address', data.address ?? 'N/A'),
                            ],
                          ),
                          const SizedBox(height: 12),

                          // 4. Fee Summary Card
                          _buildSectionContainer(
                            title: 'Fee Summary',
                            icon: Icons.account_balance_wallet_rounded,
                            children: [
                              _buildDetailRow('Fee Status', (data.feeStatus ?? 'UNPAID').toUpperCase()),
                              _buildDetailRow('Fee Amount', '₹${feeSummary?.feeAmount ?? data.feeAmount ?? 0}'),
                              _buildDetailRow('Paid Total', '₹${feeSummary?.paidTotal ?? data.feePaidAmount ?? 0}'),
                              _buildDetailRow('Discount', '₹${feeSummary?.discount ?? 0}'),
                              _buildDetailRow('Outstanding', '₹${feeSummary?.outstanding ?? 0}'),
                            ],
                          ),
                          const SizedBox(height: 24),
                        ],
                      ),
                    ),
                  );
                }),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSectionContainer({
    required String title,
    required IconData icon,
    required List<Widget> children,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.03),
            blurRadius: 8,
            offset: const Offset(0, 2),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(icon, size: 18, color: const Color(0xFF4F46E5)),
              const SizedBox(width: 8),
              Text(
                title,
                style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                  color: const Color(0xFF1E293B),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          const Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
          const SizedBox(height: 6),
          ...children,
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 4),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: const Color(0xFF64748B),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              value,
              style: GoogleFonts.poppins(
                fontSize: 12.5,
                fontWeight: FontWeight.w600,
                color: const Color(0xFF1E293B),
              ),
              textAlign: TextAlign.end,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildBadge({
    required String text,
    required Color bgColor,
    required Color borderColor,
    required Color textColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(6),
        border: Border.all(color: borderColor),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.bold,
          color: textColor,
        ),
      ),
    );
  }
}
