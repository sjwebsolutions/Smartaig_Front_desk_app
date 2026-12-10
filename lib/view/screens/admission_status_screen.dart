import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../models/admission_model.dart';
import '../../view_models/get_x/admission_status_controller.dart';
import 'admission_registration_detail_screen.dart';

class AdmissionStatusScreen extends StatefulWidget {
  const AdmissionStatusScreen({super.key});

  @override
  State<AdmissionStatusScreen> createState() => _AdmissionStatusScreenState();
}

class _AdmissionStatusScreenState extends State<AdmissionStatusScreen> with SingleTickerProviderStateMixin {
  final AdmissionStatusController _controller = Get.put(AdmissionStatusController());
  late TabController _tabController;

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: 2, vsync: this);
    WidgetsBinding.instance.addPostFrameCallback((_) {
      _controller.fetchAdmissionRegistrations();
      _controller.fetchEntranceTestVerificationQueue();
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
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
                          'ADMISSION STATUS',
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

              // Top Modern 2-Tab Navigation Bar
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

              // TabBarView Content Body
              Expanded(
                child: TabBarView(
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
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Entrance Test Verification Metrics Section
            Obx(() {
              final queueData = _controller.entranceQueueData.value;
              final pendingCount = queueData?.pendingCount ?? 0;
              final method = (queueData?.verificationMethod ?? 'QR / Code').toUpperCase();

              return GridView.count(
                crossAxisCount: 2,
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
                childAspectRatio: 2.1,
                children: [
                  _buildSummaryCard(
                    label: 'Pending Queue',
                    value: '$pendingCount',
                    icon: Icons.hourglass_top_rounded,
                    bgColor: const Color(0xFFFFFBEB),
                    borderColor: const Color(0xFFFDE68A),
                    iconColor: const Color(0xFFD97706),
                  ),
                  _buildSummaryCard(
                    label: 'Method',
                    value: method,
                    icon: Icons.qr_code_scanner_rounded,
                    bgColor: const Color(0xFFEFF6FF),
                    borderColor: const Color(0xFFBFDBFE),
                    iconColor: const Color(0xFF2563EB),
                  ),
                ],
              );
            }),
            const SizedBox(height: 16),

            // List Header
            Text(
              'Test Verification Queue',
              style: GoogleFonts.poppins(
                fontSize: 14,
                fontWeight: FontWeight.bold,
                color: const Color(0xFF1E293B),
              ),
            ),
            const SizedBox(height: 10),

            // Verification Queue List or Loader / Empty State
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

              if (pendingQueueList.isEmpty) {
                return _buildEmptyCard('No Pending Verifications', 'All entrance test verifications are up to date.');
              }

              return _buildPendingQueueListView(pendingQueueList);
            }),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  // ============================================================================
  // REUSABLE BUILDERS
  // ============================================================================
  Widget _buildPendingQueueListView(List<EntranceTestPendingQueueItem> list) {
    return ListView.separated(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: list.length,
      separatorBuilder: (context, index) => const SizedBox(height: 12),
      itemBuilder: (context, index) {
        final item = list[index];

        final className = item.className;
        final streamName = item.streamName;
        String classDisplay = className ?? '';
        if (streamName != null && streamName.isNotEmpty) {
          classDisplay = classDisplay.isNotEmpty ? '$classDisplay ($streamName)' : streamName;
        }

        final teacher = item.assignedTeacher;
        final teacherName = teacher?.name;
        final teacherUid = teacher?.uid;

        return Container(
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
                // Top Row: Code Badge & Ref Number
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    _buildBadge(
                      text: 'CODE: ${item.verificationCode ?? 'N/A'}',
                      bgColor: const Color(0xFFEEF2FF),
                      borderColor: const Color(0xFFC7D2FE),
                      textColor: const Color(0xFF4F46E5),
                    ),
                    _buildBadge(
                      text: item.refNumber ?? 'AE-#',
                      bgColor: const Color(0xFFF8FAFC),
                      borderColor: const Color(0xFFE2E8F0),
                      textColor: const Color(0xFF475569),
                    ),
                  ],
                ),
                const SizedBox(height: 8),

                // Full Name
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

                const SizedBox(height: 8),
                const Divider(height: 1, thickness: 1, color: Color(0xFFF1F5F9)),
                const SizedBox(height: 10),

                // Class & Father Info Row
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

                // Phone & Pattern Details Row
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
                          if (item.examPattern != null && item.examPattern!.isNotEmpty)
                            _buildBadge(
                              text: item.examPattern!,
                              bgColor: const Color(0xFFF5F3FF),
                              borderColor: const Color(0xFFDDD6FE),
                              textColor: const Color(0xFF7C3AED),
                            ),
                          if (item.durationMinutes != null)
                            _buildBadge(
                              text: '${item.durationMinutes} MINS',
                              bgColor: const Color(0xFFFFFBEB),
                              borderColor: const Color(0xFFFDE68A),
                              textColor: const Color(0xFFD97706),
                            ),
                        ],
                      ),
                    ),
                  ],
                ),

                if (teacherName != null && teacherName.isNotEmpty) ...[
                  const SizedBox(height: 8),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                    decoration: BoxDecoration(
                      color: const Color(0xFFF1F5F9),
                      borderRadius: BorderRadius.circular(6),
                    ),
                    child: Row(
                      children: [
                        const Icon(Icons.person_outline_rounded, size: 13, color: Color(0xFF64748B)),
                        const SizedBox(width: 4),
                        Expanded(
                          child: Text(
                            'Teacher: $teacherName${teacherUid != null && teacherUid.isNotEmpty ? ' (UID: $teacherUid)' : ''}',
                            style: GoogleFonts.poppins(
                              fontSize: 11,
                              fontWeight: FontWeight.w500,
                              color: const Color(0xFF475569),
                            ),
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ],
            ),
          );
        },
      );
  }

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
