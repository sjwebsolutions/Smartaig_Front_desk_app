import 'package:get/get.dart';
import '../../models/admission_model.dart';
import '../../services/admission_service.dart';
import '../../utils/app_error_formatter.dart';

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
}
