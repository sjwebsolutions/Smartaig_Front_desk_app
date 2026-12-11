import 'package:get/get.dart';
import '../../models/admission_model.dart';
import '../../services/admission_service.dart';
import '../../utils/app_error_formatter.dart';
import '../../utils/app_snackbar.dart';

class AdmissionStatusController extends GetxController {
  final AdmissionService _service = AdmissionService();

  // Tab 1: Admission Register State
  var isLoading = false.obs;
  var errorMessage = ''.obs;
  Rxn<AdmissionRegistrationsSummary> summary = Rxn<AdmissionRegistrationsSummary>();
  var registrationList = <AdmissionRegistrationItem>[].obs;
  Rxn<AdmissionRegistrationsMeta> meta = Rxn<AdmissionRegistrationsMeta>();

  // Detail State
  var isDetailLoading = false.obs;
  var detailErrorMessage = ''.obs;
  Rxn<AdmissionRegistrationDetailModel> registrationDetail = Rxn<AdmissionRegistrationDetailModel>();

  // Tab 2: Test Verify / Entrance Queue State
  var isEntranceLoading = false.obs;
  var entranceErrorMessage = ''.obs;
  Rxn<EntranceTestVerificationQueueData> entranceQueueData = Rxn<EntranceTestVerificationQueueData>();

  @override
  void onInit() {
    super.onInit();
    fetchAdmissionRegistrations();
    fetchEntranceTestVerificationQueue();
  }

  Future<void> fetchAdmissionRegistrations({int page = 1, bool isSilent = false}) async {
    if (!isSilent) {
      isLoading.value = true;
    }
    errorMessage.value = '';

    try {
      final response = await _service.fetchAdmissionRegistrations(page: page);
      if (response.success == true) {
        summary.value = response.summary;
        registrationList.assignAll(response.data ?? []);
        meta.value = response.meta;
      } else {
        errorMessage.value = 'Failed to load admission registrations.';
      }
    } catch (e) {
      errorMessage.value = AppErrorFormatter.format(e);
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> fetchAdmissionRegistrationDetail(int id) async {
    isDetailLoading.value = true;
    detailErrorMessage.value = '';
    registrationDetail.value = null;

    try {
      final response = await _service.fetchAdmissionRegistrationDetail(id);
      if (response.success == true && response.data != null) {
        registrationDetail.value = response.data;
      } else {
        detailErrorMessage.value = 'Failed to load registration detail.';
      }
    } catch (e) {
      detailErrorMessage.value = AppErrorFormatter.format(e);
    } finally {
      isDetailLoading.value = false;
    }
  }

  Future<void> fetchEntranceTestVerificationQueue({bool isSilent = false}) async {
    if (!isSilent) {
      isEntranceLoading.value = true;
    }
    entranceErrorMessage.value = '';

    try {
      final response = await _service.fetchEntranceTestVerificationQueue();
      if (response.success == true && response.data != null) {
        entranceQueueData.value = response.data;
      } else {
        entranceErrorMessage.value = 'Failed to load entrance test verification queue.';
      }
    } catch (e) {
      entranceErrorMessage.value = AppErrorFormatter.format(e);
    } finally {
      isEntranceLoading.value = false;
    }
  }

  // Entrance Test Filters & Verification
  var selectedTestFilter = 'pending'.obs; // 'pending', 'verified', 'all'
  var isVerifyingCode = false.obs;

  Future<bool> verifyCandidateCode(String codeOrQr, {String via = 'code'}) async {
    final cleanInput = codeOrQr.trim();
    if (cleanInput.isEmpty) {
      AppSnackbar.showError(title: 'Validation Error', message: 'Please enter a verification code.');
      return false;
    }

    isVerifyingCode.value = true;
    try {
      final response = await _service.verifyEntranceTestCandidate(
        codeOrQr: cleanInput,
        via: via,
      );

      if (response.success == true) {
        final msg = response.message ?? 'Candidate verified successfully.';
        AppSnackbar.showSuccess(title: 'Verified', message: msg);
        fetchEntranceTestVerificationQueue(isSilent: true);
        return true;
      } else {
        AppSnackbar.showError(title: 'Verification Failed', message: response.message ?? 'Verification failed.');
        return false;
      }
    } catch (e) {
      AppSnackbar.showError(
        title: AppErrorFormatter.getTitle(e, defaultTitle: 'Error'),
        message: AppErrorFormatter.format(e),
      );
      return false;
    } finally {
      isVerifyingCode.value = false;
    }
  }

  // Store Registration State & Metadata
  var isStoringRegistration = false.obs;
  var isMetaLoading = false.obs;
  Rxn<AdmissionMetaDataModel> registrationMetaData = Rxn<AdmissionMetaDataModel>();

  Future<void> fetchAdmissionRegistrationMeta() async {
    isMetaLoading.value = true;
    try {
      final response = await _service.fetchAdmissionRegistrationMeta();
      if (response.success == true && response.data != null) {
        registrationMetaData.value = response.data;
      }
    } catch (_) {
    } finally {
      isMetaLoading.value = false;
    }
  }

  Future<bool> storeAdmissionRegistration({
    required String fullName,
    required String gender,
    required String fatherMobile,
    required String address,
    required String studentClassId,
    String? studentStreamId,
    String? sessionYear,
    String? testMode,
    String? dob,
    String? category,
    String? religion,
    String? fatherName,
    String? motherName,
    String? city,
    String? state,
    String? pincode,
    String? aadhaarNo,
    String? remarks,
    dynamic studentImageFile,
  }) async {
    isStoringRegistration.value = true;
    try {
      final response = await _service.storeAdmissionRegistration(
        fullName: fullName,
        gender: gender,
        fatherMobile: fatherMobile,
        address: address,
        studentClassId: studentClassId,
        studentStreamId: studentStreamId,
        sessionYear: sessionYear,
        testMode: testMode,
        dob: dob,
        category: category,
        religion: religion,
        fatherName: fatherName,
        motherName: motherName,
        city: city,
        state: state,
        pincode: pincode,
        aadhaarNo: aadhaarNo,
        remarks: remarks,
        studentImageFile: studentImageFile,
      );

      if (response.success == true || response.data != null) {
        fetchAdmissionRegistrations(isSilent: true);
        return true;
      } else {
        AppSnackbar.showError(
          title: 'Registration Failed',
          message: response.message ?? 'Could not create registration.',
        );
        return false;
      }
    } catch (e) {
      AppSnackbar.showError(
        title: AppErrorFormatter.getTitle(e, defaultTitle: 'Error'),
        message: AppErrorFormatter.format(e),
      );
      return false;
    } finally {
      isStoringRegistration.value = false;
    }
  }
}
