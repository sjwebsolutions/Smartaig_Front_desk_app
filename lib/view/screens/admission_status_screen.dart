import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/admission_model.dart';
import '../../view_models/get_x/admission_status_controller.dart';
import 'add_admission_enquiry_screen.dart';
import 'admission_registration_detail_screen.dart';
import 'qr_attendance_scanner_screen.dart';

class AdmissionStatusScreen extends StatefulWidget {
  final int initialIndex;
  final bool isTestVerifyOnly;
  final bool isAdmissionRegisterOnly;

  const AdmissionStatusScreen({
    super.key,
    this.initialIndex = 0,
    this.isTestVerifyOnly = false,
    this.isAdmissionRegisterOnly = false,
  });

  @override
  State<AdmissionStatusScreen> createState() => _AdmissionStatusScreenState();
}

class _AdmissionStatusScreenState extends State<AdmissionStatusScreen> with SingleTickerProviderStateMixin {
  final AdmissionStatusController _controller = Get.put(AdmissionStatusController());
  late TabController _tabController;
  final TextEditingController _verifyCodeController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this, initialIndex: widget.initialIndex);
    _tabController.addListener(() {
      if (mounted) setState(() {});
    });
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.fetchAdmissionRegistrations();
      _controller.fetchEntranceTestVerificationQueue();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    _verifyCodeController.dispose();
    super.dispose();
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
    final isTestOnly = widget.isTestVerifyOnly;
    final isRegisterOnly = widget.isAdmissionRegisterOnly;
    final isSingleMode = isTestOnly || isRegisterOnly;

    return Scaffold(
      floatingActionButton: (isRegisterOnly || (!isTestOnly && _tabController.index == 0))
          ? FloatingActionButton.extended(
              onPressed: () => Get.to(() => const AddAdmissionEnquiryScreen()),
              backgroundColor: const Color(0xFF4F46E5),
              elevation: 4,
              icon: const Icon(Icons.add_rounded, color: Colors.white, size: 22),
              label: Text(
                'Store Admission',
                style: GoogleFonts.poppins(
                  fontSize: 13.5,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 0.3,
                ),
              ),
            )
          : null,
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
                          isTestOnly ? 'TEST VERIFY' : 'ADMISSION STATUS',
                          style: GoogleFonts.poppins(
                            fontSize: 17,
                            fontWeight: FontWeight.bold,
                            color: const Color(0xFF2C3E50),
                            letterSpacing: 1.1,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                    const SizedBox(width: 48), // Spacer to balance back icon
                  ],
                ),
              ),

              // Top Modern 2-Tab Navigation Bar (hidden in single mode)
              if (!isSingleMode)
                Container(
                  margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
                  height: 42,
                  padding: const EdgeInsets.all(3),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: const Color(0xFFE2E8F0)),
                    boxShadow: [
                      BoxShadow(
                        color: Colors.black.withValues(alpha: 0.04),
                        blurRadius: 8,
                        offset: const Offset(0, 2),
                      ),
                    ],
                  ),
                  child: TabBar(
                    controller: _tabController,
                    indicator: BoxDecoration(
                      color: const Color(0xFF4F46E5),
                      borderRadius: BorderRadius.circular(9),
                    ),
                    indicatorSize: TabBarIndicatorSize.tab,
                    dividerColor: Colors.transparent,
                    labelColor: Colors.white,
                    unselectedLabelColor: const Color(0xFF64748B),
                    labelStyle: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                    unselectedLabelStyle: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                    ),
                    tabs: const [
                      Tab(text: 'Admission Register'),
                      Tab(text: 'Test Verify'),
                    ],
                  ),
                ),

              // Content Body
              Expanded(
                child: isSingleMode
                    ? (isTestOnly ? _buildAdmissionEntranceTab() : _buildAdmissionRegisterTab())
                    : TabBarView(
                        controller: _tabController,
                        children: [
                          // Tab 1: Admission Register
                          _buildAdmissionRegisterTab(),

                          // Tab 2: Test Verify / Entrance Test Queue
                          _buildAdmissionEntranceTab(),
                        ],
                      ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  // ============================================================================
  // TAB 1: ADMISSION REGISTER
  // ============================================================================
  Widget _buildAdmissionRegisterTab() {
    return RefreshIndicator(
      onRefresh: () => _controller.fetchAdmissionRegistrations(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Summary Metrics Section
            Obx(() {
              final summary = _controller.summary.value;
              final total = summary?.total ?? 0;
              final feePending = summary?.feePending ?? 0;
              final readyForTest = summary?.readyForTest ?? 0;
              final admitted = summary?.admitted ?? 0;

              return GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.1,
                children: [
                  _buildSummaryCard(
                    label: 'Total Registrations',
                    value: '$total',
                    icon: Icons.assignment_rounded,
                    bgColor: const Color(0xFFEFF6FF),
                    borderColor: const Color(0xFFBFDBFE),
                    iconColor: const Color(0xFF2563EB),
                  ),
                  _buildSummaryCard(
                    label: 'Fee Pending',
                    value: '$feePending',
                    icon: Icons.pending_actions_rounded,
                    bgColor: const Color(0xFFFFFBEB),
                    borderColor: const Color(0xFFFDE68A),
                    iconColor: const Color(0xFFD97706),
                  ),
                  _buildSummaryCard(
                    label: 'Ready For Test',
                    value: '$readyForTest',
                    icon: Icons.quiz_rounded,
                    bgColor: const Color(0xFFF5F3FF),
                    borderColor: const Color(0xFFDDD6FE),
                    iconColor: const Color(0xFF7C3AED),
                  ),
                  _buildSummaryCard(
                    label: 'Admitted',
                    value: '$admitted',
                    icon: Icons.check_circle_rounded,
                    bgColor: const Color(0xFFECFDF5),
                    borderColor: const Color(0xFFA7F3D0),
                    iconColor: const Color(0xFF059669),
                  ),
                ],
              );
            }),
            const SizedBox(height: 16),

            // List Header
            Text(
              'Registrations List',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 10),

            // List Data or Loader / Empty State
            Obx(() {
              if (_controller.isLoading.value) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (_controller.errorMessage.value.isNotEmpty) {
                return _buildErrorCard(_controller.errorMessage.value, () => _controller.fetchAdmissionRegistrations());
              }

              final list = _controller.registrationList;
              if (list.isEmpty) {
                return _buildEmptyCard('No Registrations Found', 'New admission registrations will appear here.');
              }

              return _buildRegistrationsListView(list);
            }),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ============================================================================
  // TAB 2: TEST VERIFY / ENTRANCE TEST QUEUE
  // ============================================================================
  Widget _buildAdmissionEntranceTab() {
    return RefreshIndicator(
      onRefresh: () => _controller.fetchEntranceTestVerificationQueue(),
      child: SingleChildScrollView(
        physics: const AlwaysScrollableScrollPhysics(parent: BouncingScrollPhysics()),
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // 1. Code Input & Verification Top Bar Card
            Container(
              padding: const EdgeInsets.all(10),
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
              child: Row(
                children: [
                  Expanded(
                    child: Container(
                      height: 44,
                      padding: const EdgeInsets.symmetric(horizontal: 10),
                      decoration: BoxDecoration(
                        color: const Color(0xFFF8FAFC),
                        borderRadius: BorderRadius.circular(10),
                        border: Border.all(color: const Color(0xFFE2E8F0)),
                      ),
                      child: Row(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(4),
                            decoration: BoxDecoration(
                              color: const Color(0xFF1E2958),
                              borderRadius: BorderRadius.circular(6),
                            ),
                            child: const Icon(Icons.pin_outlined, color: Colors.white, size: 16),
                          ),
                          const SizedBox(width: 8),
                          Expanded(
                            child: TextField(
                              controller: _verifyCodeController,
                              keyboardType: TextInputType.text,
                              style: GoogleFonts.poppins(fontSize: 13, color: const Color(0xFF1E293B)),
                              decoration: InputDecoration(
                                hintText: 'Enter Code (e.g. 450...',
                                hintStyle: GoogleFonts.poppins(fontSize: 12.5, color: const Color(0xFF94A3B8)),
                                border: InputBorder.none,
                                isDense: true,
                                contentPadding: EdgeInsets.zero,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Obx(() {
                    return ElevatedButton(
                      onPressed: _controller.isVerifyingCode.value
                          ? null
                          : () async {
                              final text = _verifyCodeController.text;
                              final ok = await _controller.verifyCandidateCode(text);
                              if (ok) _verifyCodeController.clear();
                            },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF1E2958),
                        foregroundColor: Colors.white,
                        elevation: 0,
                        minimumSize: const Size(70, 44),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                        padding: const EdgeInsets.symmetric(horizontal: 14),
                      ),
                      child: _controller.isVerifyingCode.value
                          ? const SizedBox(
                              width: 16,
                              height: 16,
                              child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2),
                            )
                          : Text(
                              'VERIFY',
                              style: GoogleFonts.poppins(fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 0.5),
                            ),
                    );
                  }),
                  const SizedBox(width: 6),
                  InkWell(
                    onTap: () {
                      Get.to(() => QrAttendanceScannerScreen(
                            title: 'TEST VERIFY SCANNER',
                            onScan: (code) async {
                              Get.back();
                              return await _controller.verifyCandidateCode(code, via: 'qr');
                            },
                          ));
                    },
                    borderRadius: BorderRadius.circular(10),
                    child: Container(
                      width: 44,
                      height: 44,
                      decoration: BoxDecoration(
                        color: const Color(0xFF0284C7),
                        borderRadius: BorderRadius.circular(10),
                      ),
                      child: const Icon(Icons.qr_code_scanner_rounded, color: Colors.white, size: 20),
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // 2. Metrics Summary Card (Pending & Verified)
            Obx(() {
              final queueData = _controller.entranceQueueData.value;
              final pendingCount = queueData?.pendingCount ?? queueData?.pendingQueue?.length ?? 0;
              final verifiedCount = queueData?.verifiedCount ?? queueData?.recentVerified?.length ?? 0;

              return Container(
                padding: const EdgeInsets.symmetric(vertical: 14, horizontal: 16),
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
                child: Row(
                  children: [
                    // Pending Metric
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Color(0xFFFFF7ED),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.hourglass_top_rounded, color: Color(0xFFEA580C), size: 18),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '$pendingCount',
                            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFFEA580C)),
                          ),
                          Text(
                            'Pending',
                            style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF64748B), fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                    Container(height: 45, width: 1, color: const Color(0xFFF1F5F9)),
                    // Verified Metric
                    Expanded(
                      child: Column(
                        children: [
                          Container(
                            padding: const EdgeInsets.all(8),
                            decoration: const BoxDecoration(
                              color: Color(0xFFF0FDF4),
                              shape: BoxShape.circle,
                            ),
                            child: const Icon(Icons.check_circle_rounded, color: Color(0xFF16A34A), size: 18),
                          ),
                          const SizedBox(height: 6),
                          Text(
                            '$verifiedCount',
                            style: GoogleFonts.poppins(fontSize: 18, fontWeight: FontWeight.bold, color: const Color(0xFF16A34A)),
                          ),
                          Text(
                            'Verified',
                            style: GoogleFonts.poppins(fontSize: 12, color: const Color(0xFF64748B), fontWeight: FontWeight.w500),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              );
            }),

            const SizedBox(height: 12),

            // 3. Segmented Filter Tabs (Pending, Verified, All)
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.03),
                    blurRadius: 8,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Obx(() {
                final currentFilter = _controller.selectedTestFilter.value;
                return Row(
                  children: [
                    _buildSegmentTab('Pending', 'pending', currentFilter),
                    _buildSegmentTab('Verified', 'verified', currentFilter),
                    _buildSegmentTab('All', 'all', currentFilter),
                  ],
                );
              }),
            ),

            const SizedBox(height: 12),

            // 4. Candidate List Content Section
            Obx(() {
              if (_controller.isEntranceLoading.value) {
                return const Padding(
                  padding: EdgeInsets.symmetric(vertical: 40),
                  child: Center(
                    child: CircularProgressIndicator(),
                  ),
                );
              }

              if (_controller.entranceErrorMessage.value.isNotEmpty) {
                return _buildErrorCard(_controller.entranceErrorMessage.value, () => _controller.fetchEntranceTestVerificationQueue());
              }

              final queueData = _controller.entranceQueueData.value;
              final pendingQueueList = queueData?.pendingQueue ?? [];
              final recentVerifiedList = queueData?.recentVerified ?? [];
              final filter = _controller.selectedTestFilter.value;

              final List<Widget> cardItems = [];

              if (filter == 'pending' || filter == 'all') {
                for (var item in pendingQueueList) {
                  final teacher = item.assignedTeacher;
                  cardItems.add(
                    _buildCandidateCard(
                      name: item.fullName ?? 'N/A',
                      status: 'PENDING',
                      className: item.className ?? '',
                      refNumber: item.refNumber ?? 'AE-#',
                      code: item.verificationCode ?? '',
                      fatherName: item.fatherName ?? '',
                      fatherMobile: item.fatherMobile ?? '',
                      teacherName: teacher?.name ?? '',
                      teacherUid: teacher?.uid ?? '',
                      examPattern: item.examPattern ?? '',
                      durationMinutes: item.durationMinutes,
                      expiresAt: item.expiresAt ?? '',
                    ),
                  );
                }
              }

              if (filter == 'verified' || filter == 'all') {
                for (var item in recentVerifiedList) {
                  cardItems.add(
                    _buildCandidateCard(
                      name: item.fullName ?? 'N/A',
                      status: (item.status ?? 'VERIFIED').toUpperCase(),
                      className: item.className ?? '',
                      refNumber: item.refNumber ?? 'AE-#',
                      code: '',
                      fatherName: '',
                      fatherMobile: '',
                      teacherName: '',
                      teacherUid: '',
                      examPattern: '',
                      durationMinutes: null,
                      expiresAt: item.verifiedAt ?? '',
                    ),
                  );
                }
              }

              if (cardItems.isEmpty) {
                return _buildEmptyCard('No Records Found', 'No verifications match the selected filter.');
              }

              return ListView.separated(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: cardItems.length,
                separatorBuilder: (context, index) => const SizedBox(height: 12),
                itemBuilder: (context, index) => cardItems[index],
              );
            }),

            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSegmentTab(String label, String value, String selectedValue) {
    final isSelected = selectedValue == value;
    return Expanded(
      child: GestureDetector(
        onTap: () => _controller.selectedTestFilter.value = value,
        child: Container(
          padding: const EdgeInsets.symmetric(vertical: 8),
          decoration: BoxDecoration(
            color: isSelected ? const Color(0xFF1E2958) : Colors.transparent,
            borderRadius: BorderRadius.circular(8),
          ),
          alignment: Alignment.center,
          child: Text(
            label,
            style: GoogleFonts.poppins(
              fontSize: 13,
              fontWeight: isSelected ? FontWeight.bold : FontWeight.w500,
              color: isSelected ? Colors.white : const Color(0xFF64748B),
            ),
          ),
        ),
      ),
    );
  }

  String formatExpiresAt(String? isoString) {
    if (isoString == null || isoString.isEmpty) return '';
    try {
      final dt = DateTime.parse(isoString).toLocal();
      final months = ['Jan', 'Feb', 'Mar', 'Apr', 'May', 'Jun', 'Jul', 'Aug', 'Sep', 'Oct', 'Nov', 'Dec'];
      final month = months[dt.month - 1];
      final day = dt.day.toString().padLeft(2, '0');
      final year = dt.year;
      final hour = dt.hour % 12 == 0 ? 12 : dt.hour % 12;
      final minute = dt.minute.toString().padLeft(2, '0');
      final ampm = dt.hour >= 12 ? 'PM' : 'AM';
      return '$day $month $year, ${hour.toString().padLeft(2, '0')}:$minute $ampm';
    } catch (_) {
      return isoString;
    }
  }

  Widget _buildCandidateCard({
    required String name,
    required String status,
    required String className,
    required String refNumber,
    required String code,
    required String fatherName,
    required String fatherMobile,
    required String teacherName,
    required String teacherUid,
    required String examPattern,
    required dynamic durationMinutes,
    required String expiresAt,
  }) {
    final statusUpper = status.toUpperCase();
    Color statusBg = const Color(0xFFFEF3C7);
    Color statusText = const Color(0xFFD97706);

    if (statusUpper == 'VERIFIED') {
      statusBg = const Color(0xFFDCFCE7);
      statusText = const Color(0xFF166534);
    } else if (statusUpper == 'CONSUMED') {
      statusBg = const Color(0xFFF1F5F9);
      statusText = const Color(0xFF475569);
    }

    return Container(
      padding: const EdgeInsets.all(14),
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
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // 1. Name & Status Badge Row
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Expanded(
                child: Text(
                  name,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF0F172A),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  color: statusBg,
                  borderRadius: BorderRadius.circular(6),
                ),
                child: Text(
                  statusUpper,
                  style: GoogleFonts.poppins(
                    fontSize: 11,
                    fontWeight: FontWeight.bold,
                    color: statusText,
                    letterSpacing: 0.5,
                  ),
                ),
              ),
            ],
          ),

          const SizedBox(height: 8),

          // 2. Class Badge Row
          if (className.isNotEmpty) ...[
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
              decoration: BoxDecoration(
                color: const Color(0xFFEFF6FF),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: const Color(0xFFBFDBFE)),
              ),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  const Icon(Icons.school_outlined, size: 14, color: Color(0xFF2563EB)),
                  const SizedBox(width: 4),
                  Text(
                    className,
                    style: GoogleFonts.poppins(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      color: const Color(0xFF2563EB),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
          ],

          // 3. Ref & Code Box
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
            decoration: BoxDecoration(
              color: const Color(0xFFF0F9FF),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFBAE6FD)),
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Row(
                  children: [
                    const Text(
                      '# ',
                      style: TextStyle(fontWeight: FontWeight.bold, color: Color(0xFF0284C7), fontSize: 13),
                    ),
                    Text(
                      'Ref: $refNumber',
                      style: GoogleFonts.poppins(
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                        color: const Color(0xFF0284C7),
                      ),
                    ),
                  ],
                ),
                if (code.isNotEmpty)
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFF0284C7),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Text(
                      'Code: $code',
                      style: GoogleFonts.poppins(
                        fontSize: 12,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                      ),
                    ),
                  ),
              ],
            ),
          ),

          const SizedBox(height: 10),

          // 4. Grey Details Container Box
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFF8FAFC),
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: const Color(0xFFE2E8F0)),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Father Info
                if (fatherName.isNotEmpty || fatherMobile.isNotEmpty) ...[
                  Row(
                    children: [
                      const Icon(Icons.person_outline_rounded, size: 15, color: Color(0xFF64748B)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Father Name: $fatherName${fatherMobile.isNotEmpty ? ' ($fatherMobile)' : ''}',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF334155),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],

                // Teacher Info
                if (teacherName.isNotEmpty) ...[
                  Row(
                    children: [
                      const Icon(Icons.badge_outlined, size: 15, color: Color(0xFF64748B)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Teacher: $teacherName${teacherUid.isNotEmpty ? ' (UID: $teacherUid)' : ''}',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF334155),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 6),
                ],

                // Exam Pattern & Duration Info
                if (examPattern.isNotEmpty || durationMinutes != null) ...[
                  Row(
                    children: [
                      const Icon(Icons.help_outline_rounded, size: 15, color: Color(0xFF64748B)),
                      const SizedBox(width: 6),
                      Expanded(
                        child: Text(
                          'Exam Pattern: $examPattern${durationMinutes != null ? ' ($durationMinutes mins)' : ''}',
                          style: GoogleFonts.poppins(
                            fontSize: 12,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF334155),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ],
                  ),
                ],
              ],
            ),
          ),

          // 5. Expiration Row
          if (expiresAt.isNotEmpty) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                const Icon(Icons.access_time_rounded, size: 14, color: Color(0xFFEA580C)),
                const SizedBox(width: 6),
                Text(
                  'Expires: ${formatExpiresAt(expiresAt)}',
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    fontWeight: FontWeight.w600,
                    color: const Color(0xFFEA580C),
                  ),
                ),
              ],
            ),
          ],
        ],
      ),
    );
  }

  // ============================================================================
  // REUSABLE BUILDERS
  // ============================================================================

  Widget _buildRegistrationsListView(List list) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = list[index];

        final className = item.classInfo?.name;
        final streamName = item.streamInfo?.name;
        String classDisplay = className ?? '';
        if (streamName != null && streamName.isNotEmpty) {
          classDisplay = classDisplay.isNotEmpty ? '$classDisplay ($streamName)' : streamName;
        }

        final regStatus = item.registrationStatus ?? 'registered';
        final feeStatus = item.feeStatus ?? 'unpaid';

        return InkWell(
          onTap: () {
            if (item.id != null) {
              Get.to(() => AdmissionRegistrationDetailScreen(registrationId: item.id!));
            }
          },
          borderRadius: BorderRadius.circular(14),
          child: Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(14),
              border: Border.all(color: const Color(0xFFE2E8F0), width: 1),
              boxShadow: [
                BoxShadow(
                  color: Colors.black.withValues(alpha: 0.04),
                  blurRadius: 10,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // Top Row: Square Student Image & Key Header Info
                Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    // Square Student Image
                    ClipRRect(
                      borderRadius: BorderRadius.circular(12),
                      child: Container(
                        width: 58,
                        height: 58,
                        decoration: BoxDecoration(
                          color: const Color(0xFFEEF2FF),
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(
                            color: const Color(0xFFC7D2FE),
                            width: 1,
                          ),
                        ),
                        child: item.studentImageUrl != null && item.studentImageUrl!.isNotEmpty
                            ? Image.network(
                                item.studentImageUrl!,
                                fit: BoxFit.cover,
                                errorBuilder: (context, error, stackTrace) => const Icon(
                                  Icons.person_rounded,
                                  color: Color(0xFF4F46E5),
                                  size: 30,
                                ),
                              )
                            : const Icon(
                                Icons.person_rounded,
                                color: Color(0xFF4F46E5),
                                size: 30,
                              ),
                      ),
                    ),
                    const SizedBox(width: 12),

                    // Name, Ref Number & Badges
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            mainAxisAlignment: MainAxisAlignment.spaceBetween,
                            children: [
                              _buildBadge(
                                text: item.refNumber ?? 'AE-#',
                                bgColor: const Color(0xFFEEF2FF),
                                borderColor: const Color(0xFFC7D2FE),
                                textColor: const Color(0xFF4F46E5),
                              ),
                              _buildBadge(
                                text: regStatus.toUpperCase(),
                                bgColor: const Color(0xFFECFDF5),
                                borderColor: const Color(0xFFA7F3D0),
                                textColor: const Color(0xFF059669),
                              ),
                            ],
                          ),
                          const SizedBox(height: 5),
                          Text(
                            item.fullName ?? 'N/A',
                            style: GoogleFonts.poppins(
                              fontSize: 15,
                              fontWeight: FontWeight.bold,
                              color: const Color(0xFF0F172A),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 12),
                const Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
                const SizedBox(height: 10),

                // Class & Father Details
                Row(
                  children: [
                    if (classDisplay.isNotEmpty) ...[
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          color: const Color(0xFFF8FAFC),
                          borderRadius: BorderRadius.circular(6),
                          border: Border.all(color: const Color(0xFFE2E8F0)),
                        ),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            const Icon(Icons.school_rounded, size: 13, color: Color(0xFF64748B)),
                            const SizedBox(width: 4),
                            Text(
                              'Class: $classDisplay',
                              style: GoogleFonts.poppins(
                                fontSize: 11,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF334155),
                              ),
                            ),
                          ],
                        ),
                      ),
                      const SizedBox(width: 8),
                    ],
                    if (item.fatherName != null && item.fatherName!.isNotEmpty)
                      Expanded(
                        child: Text(
                          'Father: ${item.fatherName}',
                          style: GoogleFonts.poppins(
                            fontSize: 11.5,
                            fontWeight: FontWeight.w500,
                            color: const Color(0xFF64748B),
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                  ],
                ),

                const SizedBox(height: 8),

                // Mobile Phone & Fee Status Row
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    if (item.fatherMobile != null && item.fatherMobile!.isNotEmpty)
                      InkWell(
                        onTap: () => _makePhoneCall(item.fatherMobile!),
                        borderRadius: BorderRadius.circular(6),
                        child: Row(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Container(
                              padding: const EdgeInsets.all(4),
                              decoration: const BoxDecoration(
                                color: Color(0xFFDCFCE7),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.phone_rounded,
                                size: 12,
                                color: Color(0xFF16A34A),
                              ),
                            ),
                            const SizedBox(width: 6),
                            Text(
                              item.fatherMobile!,
                              style: GoogleFonts.poppins(
                                fontSize: 12,
                                fontWeight: FontWeight.w600,
                                color: const Color(0xFF2563EB),
                                decoration: TextDecoration.underline,
                                decorationColor: const Color(0xFF2563EB),
                              ),
                            ),
                          ],
                        ),
                      )
                    else
                      const SizedBox.shrink(),

                    const SizedBox(width: 6),

                    Flexible(
                      child: Wrap(
                        alignment: WrapAlignment.end,
                        crossAxisAlignment: WrapCrossAlignment.center,
                        spacing: 4,
                        runSpacing: 4,
                        children: [
                          if (item.testMode != null && item.testMode!.isNotEmpty)
                            _buildBadge(
                              text: 'TEST: ${item.testMode!.toUpperCase()}',
                              bgColor: const Color(0xFFF5F3FF),
                              borderColor: const Color(0xFFDDD6FE),
                              textColor: const Color(0xFF7C3AED),
                            ),
                          _buildBadge(
                            text: 'FEE: ${feeStatus.toUpperCase()}',
                            bgColor: feeStatus.toLowerCase() == 'paid'
                                ? const Color(0xFFECFDF5)
                                : const Color(0xFFFFFBEB),
                            borderColor: feeStatus.toLowerCase() == 'paid'
                                ? const Color(0xFFA7F3D0)
                                : const Color(0xFFFDE68A),
                            textColor: feeStatus.toLowerCase() == 'paid'
                                ? const Color(0xFF059669)
                                : const Color(0xFFD97706),
                          ),
                          if (item.sessionYear != null && item.sessionYear!.isNotEmpty)
                            Text(
                              item.sessionYear!,
                              style: GoogleFonts.poppins(
                                fontSize: 10.5,
                                fontWeight: FontWeight.w500,
                                color: const Color(0xFF94A3B8),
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
        );
      },
    );
  }

  Widget _buildErrorCard(String errorMsg, VoidCallback onRetry) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 30),
        child: Column(
          children: [
            const Icon(Icons.error_outline_rounded, size: 40, color: Color(0xFFDC2626)),
            const SizedBox(height: 8),
            Text(
              errorMsg,
              style: GoogleFonts.poppins(color: const Color(0xFFDC2626), fontSize: 13),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 12),
            ElevatedButton(
              onPressed: onRetry,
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

  Widget _buildEmptyCard(String title, String subtitle) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40, horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withValues(alpha: 0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Container(
            width: 60,
            height: 60,
            decoration: const BoxDecoration(
              color: Color(0xFFF1F5F9),
              shape: BoxShape.circle,
            ),
            child: const Icon(
              Icons.assignment_turned_in_rounded,
              size: 32,
              color: Color(0xFF94A3B8),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            title,
            style: GoogleFonts.poppins(
              fontSize: 15,
              fontWeight: FontWeight.bold,
              color: const Color(0xFF334155),
            ),
          ),
          const SizedBox(height: 4),
          Text(
            subtitle,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: const Color(0xFF64748B),
            ),
            textAlign: TextAlign.center,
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

  Widget _buildSummaryCard({
    required String label,
    required String value,
    required IconData icon,
    required Color bgColor,
    required Color borderColor,
    required Color iconColor,
  }) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: borderColor, width: 1),
      ),
      child: Row(
        children: [
          Container(
            width: 32,
            height: 32,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
            ),
            child: Icon(icon, size: 18, color: iconColor),
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: GoogleFonts.poppins(
                    fontSize: 15,
                    fontWeight: FontWeight.bold,
                    color: const Color(0xFF1E293B),
                  ),
                ),
                Text(
                  label,
                  style: GoogleFonts.poppins(
                    fontSize: 10,
                    fontWeight: FontWeight.w500,
                    color: const Color(0xFF64748B),
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
