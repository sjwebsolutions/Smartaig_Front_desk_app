class AdmissionResponseModel {
  final bool? success;
  final List<AdmissionEnquiryModel>? data;

  AdmissionResponseModel({
    this.success,
    this.data,
  });

  factory AdmissionResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return AdmissionResponseModel(
      success: parsedSuccess,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => AdmissionEnquiryModel.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class AdmissionEnquiryModel {
  final int? id;
  final String? inquiryNumber;
  final String? fullName;
  final String? gender;
  final String? dob;
  final String? sessionYear;
  final dynamic studentClassId;
  final String? className;
  final String? status;
  final String? statusLabel;
  final String? fatherName;
  final String? fatherMobile;
  final String? motherMobile;
  final String? studentImageUrl;
  final String? createdBy;
  final String? createdAt;

  AdmissionEnquiryModel({
    this.id,
    this.inquiryNumber,
    this.fullName,
    this.gender,
    this.dob,
    this.sessionYear,
    this.studentClassId,
    this.className,
    this.status,
    this.statusLabel,
    this.fatherName,
    this.fatherMobile,
    this.motherMobile,
    this.studentImageUrl,
    this.createdBy,
    this.createdAt,
  });

  factory AdmissionEnquiryModel.fromJson(Map<String, dynamic> json) {
    return AdmissionEnquiryModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      inquiryNumber: json['inquiry_number']?.toString(),
      fullName: json['full_name']?.toString(),
      gender: json['gender']?.toString(),
      dob: json['dob']?.toString(),
      sessionYear: json['session_year']?.toString(),
      studentClassId: json['student_class_id'],
      className: json['class_name']?.toString(),
      status: json['status']?.toString(),
      statusLabel: json['status_label']?.toString(),
      fatherName: json['father_name']?.toString(),
      fatherMobile: json['father_mobile']?.toString(),
      motherMobile: json['mother_mobile']?.toString(),
      studentImageUrl: json['student_image_url']?.toString(),
      createdBy: json['created_by']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}

class AdmissionDetailResponseModel {
  final bool? success;
  final AdmissionDetailModel? data;

  AdmissionDetailResponseModel({
    this.success,
    this.data,
  });

  factory AdmissionDetailResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return AdmissionDetailResponseModel(
      success: parsedSuccess,
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? AdmissionDetailModel.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}

class AdmissionDetailModel {
  final int? id;
  final String? inquiryNumber;
  final String? fullName;
  final String? gender;
  final String? dob;
  final String? aadhaarNo;
  final String? category;
  final String? religion;
  final String? caste;
  final dynamic studentClassId;
  final String? className;
  final String? previousSchool;
  final String? lastClassAttended;
  final String? reasonForLeaving;
  final String? fatherName;
  final String? motherName;
  final String? fatherMobile;
  final String? motherMobile;
  final String? fatherOccupation;
  final String? motherOccupation;
  final String? fatherQualification;
  final String? motherQualification;
  final String? familyIncome;
  final String? medicalHistory;
  final String? alternateContact;
  final String? address;
  final String? locality;
  final String? city;
  final String? state;
  final String? pincode;
  final String? sessionYear;
  final String? status;
  final String? statusLabel;
  final String? followUpStatus;
  final String? interestLevel;
  final String? remarks;
  final String? siblingsDetails;
  final String? studentImageUrl;
  final String? createdBy;
  final String? createdAt;
  final List<AdmissionFollowupItem>? followups;

  AdmissionDetailModel({
    this.id,
    this.inquiryNumber,
    this.fullName,
    this.gender,
    this.dob,
    this.aadhaarNo,
    this.category,
    this.religion,
    this.caste,
    this.studentClassId,
    this.className,
    this.previousSchool,
    this.lastClassAttended,
    this.reasonForLeaving,
    this.fatherName,
    this.motherName,
    this.fatherMobile,
    this.motherMobile,
    this.fatherOccupation,
    this.motherOccupation,
    this.fatherQualification,
    this.motherQualification,
    this.familyIncome,
    this.medicalHistory,
    this.alternateContact,
    this.address,
    this.locality,
    this.city,
    this.state,
    this.pincode,
    this.sessionYear,
    this.status,
    this.statusLabel,
    this.followUpStatus,
    this.interestLevel,
    this.remarks,
    this.siblingsDetails,
    this.studentImageUrl,
    this.createdBy,
    this.createdAt,
    this.followups,
  });

  factory AdmissionDetailModel.fromJson(Map<String, dynamic> json) {
    return AdmissionDetailModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      inquiryNumber: json['inquiry_number']?.toString(),
      fullName: json['full_name']?.toString(),
      gender: json['gender']?.toString(),
      dob: json['dob']?.toString(),
      aadhaarNo: json['aadhaar_no']?.toString(),
      category: json['category']?.toString(),
      religion: json['religion']?.toString(),
      caste: json['caste']?.toString(),
      studentClassId: json['student_class_id'],
      className: json['class_name']?.toString(),
      previousSchool: json['previous_school']?.toString(),
      lastClassAttended: json['last_class_attended']?.toString(),
      reasonForLeaving: json['reason_for_leaving']?.toString(),
      fatherName: json['father_name']?.toString(),
      motherName: json['mother_name']?.toString(),
      fatherMobile: json['father_mobile']?.toString(),
      motherMobile: json['mother_mobile']?.toString(),
      fatherOccupation: json['father_occupation']?.toString(),
      motherOccupation: json['mother_occupation']?.toString(),
      fatherQualification: json['father_qualification']?.toString(),
      motherQualification: json['mother_qualification']?.toString(),
      familyIncome: json['family_income']?.toString(),
      medicalHistory: json['medical_history']?.toString(),
      alternateContact: json['alternate_contact']?.toString(),
      address: json['address']?.toString(),
      locality: json['locality']?.toString(),
      city: json['city']?.toString(),
      state: json['state']?.toString(),
      pincode: json['pincode']?.toString(),
      sessionYear: json['session_year']?.toString(),
      status: json['status']?.toString(),
      statusLabel: json['status_label']?.toString(),
      followUpStatus: json['follow_up_status']?.toString(),
      interestLevel: json['interest_level']?.toString(),
      remarks: json['remarks']?.toString(),
      siblingsDetails: json['siblings_details']?.toString(),
      studentImageUrl: json['student_image_url']?.toString(),
      createdBy: json['created_by']?.toString(),
      createdAt: json['created_at']?.toString(),
      followups: (json['followups'] as List<dynamic>?)
          ?.map((e) => AdmissionFollowupItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class AdmissionFollowupItem {
  final int? id;
  final String? note;
  final String? session;
  final String? createdBy;
  final String? createdAt;

  AdmissionFollowupItem({
    this.id,
    this.note,
    this.session,
    this.createdBy,
    this.createdAt,
  });

  factory AdmissionFollowupItem.fromJson(Map<String, dynamic> json) {
    return AdmissionFollowupItem(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      note: json['note']?.toString(),
      session: json['session']?.toString(),
      createdBy: json['created_by']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}

class AddAdmissionFollowupResponseModel {
  final bool? success;
  final String? message;
  final AdmissionFollowupItem? data;

  AddAdmissionFollowupResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory AddAdmissionFollowupResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return AddAdmissionFollowupResponseModel(
      success: parsedSuccess,
      message: json['message']?.toString(),
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? AdmissionFollowupItem.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}

class AdmissionClassResponseModel {
  final bool? success;
  final List<AdmissionClassItem>? data;

  AdmissionClassResponseModel({
    this.success,
    this.data,
  });

  factory AdmissionClassResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return AdmissionClassResponseModel(
      success: parsedSuccess,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => AdmissionClassItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class AdmissionClassItem {
  final int? id;
  final String? name;

  AdmissionClassItem({
    this.id,
    this.name,
  });

  factory AdmissionClassItem.fromJson(Map<String, dynamic> json) {
    return AdmissionClassItem(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
    );
  }
}

class AddAdmissionResponseModel {
  final bool? success;
  final String? message;
  final AddAdmissionData? data;

  AddAdmissionResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory AddAdmissionResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return AddAdmissionResponseModel(
      success: parsedSuccess,
      message: json['message']?.toString(),
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? AddAdmissionData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}

class AddAdmissionData {
  final int? id;
  final String? inquiryNumber;
  final String? fullName;
  final String? status;
  final String? sessionYear;
  final String? studentImageUrl;
  final String? createdBy;
  final String? createdAt;

  AddAdmissionData({
    this.id,
    this.inquiryNumber,
    this.fullName,
    this.status,
    this.sessionYear,
    this.studentImageUrl,
    this.createdBy,
    this.createdAt,
  });

  factory AddAdmissionData.fromJson(Map<String, dynamic> json) {
    return AddAdmissionData(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      inquiryNumber: json['inquiry_number']?.toString(),
      fullName: json['full_name']?.toString(),
      status: json['status']?.toString(),
      sessionYear: json['session_year']?.toString(),
      studentImageUrl: json['student_image_url']?.toString(),
      createdBy: json['created_by']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}

// ============================================================================
// ADMISSION META MODELS (admission-registrations/meta)
// ============================================================================

class AdmissionMetaResponseModel {
  final bool? success;
  final AdmissionMetaDataModel? data;

  AdmissionMetaResponseModel({
    this.success,
    this.data,
  });

  factory AdmissionMetaResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return AdmissionMetaResponseModel(
      success: parsedSuccess,
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? AdmissionMetaDataModel.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'data': data?.toJson(),
    };
  }
}

class AdmissionMetaDataModel {
  final List<AdmissionMetaClassItem>? classes;
  final List<AdmissionMetaStreamItem>? streams;
  final List<AdmissionMetaTeacherItem>? teachers;
  final List<String>? sessions;
  final String? currentSession;
  final AdmissionMetaFeeSettings? feeSettings;
  final AdmissionMetaTestSettings? testSettings;

  AdmissionMetaDataModel({
    this.classes,
    this.streams,
    this.teachers,
    this.sessions,
    this.currentSession,
    this.feeSettings,
    this.testSettings,
  });

  factory AdmissionMetaDataModel.fromJson(Map<String, dynamic> json) {
    return AdmissionMetaDataModel(
      classes: (json['classes'] as List<dynamic>?)
          ?.map((e) => AdmissionMetaClassItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      streams: (json['streams'] as List<dynamic>?)
          ?.map((e) => AdmissionMetaStreamItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      teachers: (json['teachers'] as List<dynamic>?)
          ?.map((e) => AdmissionMetaTeacherItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      sessions: (json['sessions'] as List<dynamic>?)
          ?.map((e) => e.toString())
          .toList(),
      currentSession: json['current_session']?.toString(),
      feeSettings: json['fee_settings'] != null && json['fee_settings'] is Map<String, dynamic>
          ? AdmissionMetaFeeSettings.fromJson(json['fee_settings'] as Map<String, dynamic>)
          : null,
      testSettings: json['test_settings'] != null && json['test_settings'] is Map<String, dynamic>
          ? AdmissionMetaTestSettings.fromJson(json['test_settings'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'classes': classes?.map((e) => e.toJson()).toList(),
      'streams': streams?.map((e) => e.toJson()).toList(),
      'teachers': teachers?.map((e) => e.toJson()).toList(),
      'sessions': sessions,
      'current_session': currentSession,
      'fee_settings': feeSettings?.toJson(),
      'test_settings': testSettings?.toJson(),
    };
  }
}

class AdmissionMetaClassItem {
  final int? id;
  final String? name;
  final bool? isStreamClass;

  AdmissionMetaClassItem({
    this.id,
    this.name,
    this.isStreamClass,
  });

  factory AdmissionMetaClassItem.fromJson(Map<String, dynamic> json) {
    final rawIsStreamClass = json['is_stream_class'];
    bool parsedIsStreamClass = false;
    if (rawIsStreamClass == true || rawIsStreamClass == 1 || rawIsStreamClass.toString().toLowerCase() == 'true') {
      parsedIsStreamClass = true;
    }
    return AdmissionMetaClassItem(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
      isStreamClass: parsedIsStreamClass,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'is_stream_class': isStreamClass,
    };
  }
}

class AdmissionMetaStreamItem {
  final int? id;
  final String? name;

  AdmissionMetaStreamItem({
    this.id,
    this.name,
  });

  factory AdmissionMetaStreamItem.fromJson(Map<String, dynamic> json) {
    return AdmissionMetaStreamItem(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    };
  }
}

class AdmissionMetaTeacherItem {
  final int? id;
  final String? name;
  final String? teacherUniqueId;
  final String? photoUrl;
  final String? thumbnailUrl;

  AdmissionMetaTeacherItem({
    this.id,
    this.name,
    this.teacherUniqueId,
    this.photoUrl,
    this.thumbnailUrl,
  });

  factory AdmissionMetaTeacherItem.fromJson(Map<String, dynamic> json) {
    return AdmissionMetaTeacherItem(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
      teacherUniqueId: json['teacher_unique_id']?.toString(),
      photoUrl: json['photo_url']?.toString(),
      thumbnailUrl: json['thumbnail_url']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'teacher_unique_id': teacherUniqueId,
      'photo_url': photoUrl,
      'thumbnail_url': thumbnailUrl,
    };
  }
}

class AdmissionMetaFeeSettings {
  final num? defaultRegistrationFee;
  final List<dynamic>? classWiseFees;
  final bool? allowDirectWalkin;
  final bool? requireFeeForTest;

  AdmissionMetaFeeSettings({
    this.defaultRegistrationFee,
    this.classWiseFees,
    this.allowDirectWalkin,
    this.requireFeeForTest,
  });

  factory AdmissionMetaFeeSettings.fromJson(Map<String, dynamic> json) {
    final rawWalkin = json['allow_direct_walkin'];
    bool parsedWalkin = false;
    if (rawWalkin == true || rawWalkin == 1 || rawWalkin.toString().toLowerCase() == 'true') {
      parsedWalkin = true;
    }

    final rawRequireFee = json['require_fee_for_test'];
    bool parsedRequireFee = false;
    if (rawRequireFee == true || rawRequireFee == 1 || rawRequireFee.toString().toLowerCase() == 'true') {
      parsedRequireFee = true;
    }

    return AdmissionMetaFeeSettings(
      defaultRegistrationFee: json['default_registration_fee'] is num
          ? json['default_registration_fee'] as num
          : num.tryParse(json['default_registration_fee']?.toString() ?? ''),
      classWiseFees: json['class_wise_fees'] as List<dynamic>?,
      allowDirectWalkin: parsedWalkin,
      requireFeeForTest: parsedRequireFee,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'default_registration_fee': defaultRegistrationFee,
      'class_wise_fees': classWiseFees,
      'allow_direct_walkin': allowDirectWalkin,
      'require_fee_for_test': requireFeeForTest,
    };
  }
}

class AdmissionMetaTestSettings {
  final String? defaultTestMode;

  AdmissionMetaTestSettings({
    this.defaultTestMode,
  });

  factory AdmissionMetaTestSettings.fromJson(Map<String, dynamic> json) {
    return AdmissionMetaTestSettings(
      defaultTestMode: json['default_test_mode']?.toString(),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'default_test_mode': defaultTestMode,
    };
  }
}

// ============================================================================
// ADMISSION REGISTRATIONS MODELS (admission-registrations)
// ============================================================================

class AdmissionRegistrationsResponseModel {
  final bool? success;
  final AdmissionRegistrationsSummary? summary;
  final List<AdmissionRegistrationItem>? data;
  final AdmissionRegistrationsMeta? meta;

  AdmissionRegistrationsResponseModel({
    this.success,
    this.summary,
    this.data,
    this.meta,
  });

  factory AdmissionRegistrationsResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return AdmissionRegistrationsResponseModel(
      success: parsedSuccess,
      summary: json['summary'] != null && json['summary'] is Map<String, dynamic>
          ? AdmissionRegistrationsSummary.fromJson(json['summary'] as Map<String, dynamic>)
          : null,
      data: (json['data'] as List<dynamic>?)
          ?.map((e) => AdmissionRegistrationItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      meta: json['meta'] != null && json['meta'] is Map<String, dynamic>
          ? AdmissionRegistrationsMeta.fromJson(json['meta'] as Map<String, dynamic>)
          : null,
    );
  }
}

class AdmissionRegistrationsSummary {
  final int? total;
  final int? feePending;
  final int? readyForTest;
  final int? admitted;

  AdmissionRegistrationsSummary({
    this.total,
    this.feePending,
    this.readyForTest,
    this.admitted,
  });

  factory AdmissionRegistrationsSummary.fromJson(Map<String, dynamic> json) {
    return AdmissionRegistrationsSummary(
      total: json['total'] is int ? json['total'] as int : int.tryParse(json['total']?.toString() ?? ''),
      feePending: json['fee_pending'] is int ? json['fee_pending'] as int : int.tryParse(json['fee_pending']?.toString() ?? ''),
      readyForTest: json['ready_for_test'] is int ? json['ready_for_test'] as int : int.tryParse(json['ready_for_test']?.toString() ?? ''),
      admitted: json['admitted'] is int ? json['admitted'] as int : int.tryParse(json['admitted']?.toString() ?? ''),
    );
  }
}

class AdmissionRegistrationClassInfo {
  final int? id;
  final String? name;

  AdmissionRegistrationClassInfo({this.id, this.name});

  factory AdmissionRegistrationClassInfo.fromJson(Map<String, dynamic> json) {
    return AdmissionRegistrationClassInfo(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
    );
  }
}

class AdmissionRegistrationStreamInfo {
  final int? id;
  final String? name;

  AdmissionRegistrationStreamInfo({this.id, this.name});

  factory AdmissionRegistrationStreamInfo.fromJson(Map<String, dynamic> json) {
    return AdmissionRegistrationStreamInfo(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
    );
  }
}

class AdmissionRegistrationTeacherInfo {
  final int? id;
  final String? name;

  AdmissionRegistrationTeacherInfo({this.id, this.name});

  factory AdmissionRegistrationTeacherInfo.fromJson(Map<String, dynamic> json) {
    return AdmissionRegistrationTeacherInfo(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
    );
  }
}

class AdmissionRegistrationItem {
  final int? id;
  final String? refNumber;
  final String? sessionYear;
  final String? fullName;
  final String? fatherName;
  final String? fatherMobile;
  final AdmissionRegistrationClassInfo? classInfo;
  final AdmissionRegistrationStreamInfo? streamInfo;
  final AdmissionRegistrationTeacherInfo? assignedTeacher;
  final String? registrationStatus;
  final String? feeStatus;
  final num? feeAmount;
  final num? feePaidAmount;
  final String? testMode;
  final String? resultStatus;
  final bool? isEligibleForAdmission;
  final int? admittedStudentId;
  final String? studentImageUrl;
  final String? createdAt;

  AdmissionRegistrationItem({
    this.id,
    this.refNumber,
    this.sessionYear,
    this.fullName,
    this.fatherName,
    this.fatherMobile,
    this.classInfo,
    this.streamInfo,
    this.assignedTeacher,
    this.registrationStatus,
    this.feeStatus,
    this.feeAmount,
    this.feePaidAmount,
    this.testMode,
    this.resultStatus,
    this.isEligibleForAdmission,
    this.admittedStudentId,
    this.studentImageUrl,
    this.createdAt,
  });

  factory AdmissionRegistrationItem.fromJson(Map<String, dynamic> json) {
    final rawEligible = json['is_eligible_for_admission'];
    bool parsedEligible = false;
    if (rawEligible == true || rawEligible == 1 || rawEligible.toString().toLowerCase() == 'true') {
      parsedEligible = true;
    }

    return AdmissionRegistrationItem(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      refNumber: (json['ref_number'] ?? json['registration_no'] ?? json['inquiry_number'])?.toString(),
      sessionYear: json['session_year']?.toString(),
      fullName: (json['full_name'] ?? json['student_name'] ?? json['name'])?.toString(),
      fatherName: json['father_name']?.toString(),
      fatherMobile: (json['father_mobile'] ?? json['mobile'])?.toString(),
      classInfo: json['class'] != null && json['class'] is Map<String, dynamic>
          ? AdmissionRegistrationClassInfo.fromJson(json['class'] as Map<String, dynamic>)
          : null,
      streamInfo: json['stream'] != null && json['stream'] is Map<String, dynamic>
          ? AdmissionRegistrationStreamInfo.fromJson(json['stream'] as Map<String, dynamic>)
          : null,
      assignedTeacher: json['assigned_teacher'] != null && json['assigned_teacher'] is Map<String, dynamic>
          ? AdmissionRegistrationTeacherInfo.fromJson(json['assigned_teacher'] as Map<String, dynamic>)
          : null,
      registrationStatus: (json['registration_status'] ?? json['status'])?.toString(),
      feeStatus: (json['fee_status'] ?? json['payment_status'])?.toString(),
      feeAmount: json['fee_amount'] is num
          ? json['fee_amount'] as num
          : num.tryParse(json['fee_amount']?.toString() ?? ''),
      feePaidAmount: json['fee_paid_amount'] is num
          ? json['fee_paid_amount'] as num
          : num.tryParse(json['fee_paid_amount']?.toString() ?? ''),
      testMode: json['test_mode']?.toString(),
      resultStatus: json['result_status']?.toString(),
      isEligibleForAdmission: parsedEligible,
      admittedStudentId: json['admitted_student_id'] is int
          ? json['admitted_student_id'] as int
          : int.tryParse(json['admitted_student_id']?.toString() ?? ''),
      studentImageUrl: json['student_image_url']?.toString(),
      createdAt: json['created_at']?.toString(),
    );
  }
}

class AdmissionRegistrationsMeta {
  final int? currentPage;
  final int? lastPage;
  final int? perPage;
  final int? total;

  AdmissionRegistrationsMeta({
    this.currentPage,
    this.lastPage,
    this.perPage,
    this.total,
  });

  factory AdmissionRegistrationsMeta.fromJson(Map<String, dynamic> json) {
    return AdmissionRegistrationsMeta(
      currentPage: json['current_page'] is int ? json['current_page'] as int : int.tryParse(json['current_page']?.toString() ?? ''),
      lastPage: json['last_page'] is int ? json['last_page'] as int : int.tryParse(json['last_page']?.toString() ?? ''),
      perPage: json['per_page'] is int ? json['per_page'] as int : int.tryParse(json['per_page']?.toString() ?? ''),
      total: json['total'] is int ? json['total'] as int : int.tryParse(json['total']?.toString() ?? ''),
    );
  }
}

class AdmissionRegistrationFeeSummary {
  final num? feeAmount;
  final num? paidTotal;
  final num? discount;
  final num? outstanding;

  AdmissionRegistrationFeeSummary({
    this.feeAmount,
    this.paidTotal,
    this.discount,
    this.outstanding,
  });

  factory AdmissionRegistrationFeeSummary.fromJson(Map<String, dynamic> json) {
    return AdmissionRegistrationFeeSummary(
      feeAmount: json['fee_amount'] is num
          ? json['fee_amount'] as num
          : num.tryParse(json['fee_amount']?.toString() ?? ''),
      paidTotal: json['paid_total'] is num
          ? json['paid_total'] as num
          : num.tryParse(json['paid_total']?.toString() ?? ''),
      discount: json['discount'] is num
          ? json['discount'] as num
          : num.tryParse(json['discount']?.toString() ?? ''),
      outstanding: json['outstanding'] is num
          ? json['outstanding'] as num
          : num.tryParse(json['outstanding']?.toString() ?? ''),
    );
  }
}

class AdmissionRegistrationDetailResponseModel {
  final bool? success;
  final AdmissionRegistrationDetailModel? data;

  AdmissionRegistrationDetailResponseModel({
    this.success,
    this.data,
  });

  factory AdmissionRegistrationDetailResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return AdmissionRegistrationDetailResponseModel(
      success: parsedSuccess,
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? AdmissionRegistrationDetailModel.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}

class AdmissionRegistrationDetailModel {
  final int? id;
  final String? refNumber;
  final String? sessionYear;
  final String? fullName;
  final String? fatherName;
  final String? fatherMobile;
  final AdmissionRegistrationClassInfo? classInfo;
  final AdmissionRegistrationStreamInfo? streamInfo;
  final AdmissionRegistrationTeacherInfo? assignedTeacher;
  final String? registrationStatus;
  final String? feeStatus;
  final num? feeAmount;
  final num? feePaidAmount;
  final String? testMode;
  final String? resultStatus;
  final bool? isEligibleForAdmission;
  final int? admittedStudentId;
  final String? studentImageUrl;
  final String? createdAt;
  final String? gender;
  final String? dob;
  final String? motherName;
  final String? motherMobile;
  final String? address;
  final String? city;
  final String? state;
  final String? pincode;
  final String? remarks;
  final AdmissionRegistrationFeeSummary? feeSummary;
  final List<dynamic>? payments;
  final dynamic evaluationSummary;

  AdmissionRegistrationDetailModel({
    this.id,
    this.refNumber,
    this.sessionYear,
    this.fullName,
    this.fatherName,
    this.fatherMobile,
    this.classInfo,
    this.streamInfo,
    this.assignedTeacher,
    this.registrationStatus,
    this.feeStatus,
    this.feeAmount,
    this.feePaidAmount,
    this.testMode,
    this.resultStatus,
    this.isEligibleForAdmission,
    this.admittedStudentId,
    this.studentImageUrl,
    this.createdAt,
    this.gender,
    this.dob,
    this.motherName,
    this.motherMobile,
    this.address,
    this.city,
    this.state,
    this.pincode,
    this.remarks,
    this.feeSummary,
    this.payments,
    this.evaluationSummary,
  });

  factory AdmissionRegistrationDetailModel.fromJson(Map<String, dynamic> json) {
    final rawEligible = json['is_eligible_for_admission'];
    bool parsedEligible = false;
    if (rawEligible == true || rawEligible == 1 || rawEligible.toString().toLowerCase() == 'true') {
      parsedEligible = true;
    }

    return AdmissionRegistrationDetailModel(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      refNumber: (json['ref_number'] ?? json['registration_no'] ?? json['inquiry_number'])?.toString(),
      sessionYear: json['session_year']?.toString(),
      fullName: (json['full_name'] ?? json['student_name'] ?? json['name'])?.toString(),
      fatherName: json['father_name']?.toString(),
      fatherMobile: (json['father_mobile'] ?? json['mobile'])?.toString(),
      classInfo: json['class'] != null && json['class'] is Map<String, dynamic>
          ? AdmissionRegistrationClassInfo.fromJson(json['class'] as Map<String, dynamic>)
          : null,
      streamInfo: json['stream'] != null && json['stream'] is Map<String, dynamic>
          ? AdmissionRegistrationStreamInfo.fromJson(json['stream'] as Map<String, dynamic>)
          : null,
      assignedTeacher: json['assigned_teacher'] != null && json['assigned_teacher'] is Map<String, dynamic>
          ? AdmissionRegistrationTeacherInfo.fromJson(json['assigned_teacher'] as Map<String, dynamic>)
          : null,
      registrationStatus: (json['registration_status'] ?? json['status'])?.toString(),
      feeStatus: (json['fee_status'] ?? json['payment_status'])?.toString(),
      feeAmount: json['fee_amount'] is num
          ? json['fee_amount'] as num
          : num.tryParse(json['fee_amount']?.toString() ?? ''),
      feePaidAmount: json['fee_paid_amount'] is num
          ? json['fee_paid_amount'] as num
          : num.tryParse(json['fee_paid_amount']?.toString() ?? ''),
      testMode: json['test_mode']?.toString(),
      resultStatus: json['result_status']?.toString(),
      isEligibleForAdmission: parsedEligible,
      admittedStudentId: json['admitted_student_id'] is int
          ? json['admitted_student_id'] as int
          : int.tryParse(json['admitted_student_id']?.toString() ?? ''),
      studentImageUrl: json['student_image_url']?.toString(),
      createdAt: json['created_at']?.toString(),
      gender: json['gender']?.toString(),
      dob: json['dob']?.toString(),
      motherName: json['mother_name']?.toString(),
      motherMobile: json['mother_mobile']?.toString(),
      address: json['address']?.toString(),
      city: json['city']?.toString(),
      state: json['state']?.toString(),
      pincode: json['pincode']?.toString(),
      remarks: json['remarks']?.toString(),
      feeSummary: json['fee_summary'] != null && json['fee_summary'] is Map<String, dynamic>
          ? AdmissionRegistrationFeeSummary.fromJson(json['fee_summary'] as Map<String, dynamic>)
          : null,
      payments: json['payments'] as List<dynamic>?,
      evaluationSummary: json['evaluation_summary'],
    );
  }
}

// ============================================================================
// ENTRANCE TEST VERIFICATION QUEUE MODELS (entrance-test/verification/queue)
// ============================================================================

class EntranceTestVerificationQueueResponseModel {
  final bool? success;
  final EntranceTestVerificationQueueData? data;

  EntranceTestVerificationQueueResponseModel({
    this.success,
    this.data,
  });

  factory EntranceTestVerificationQueueResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return EntranceTestVerificationQueueResponseModel(
      success: parsedSuccess,
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? EntranceTestVerificationQueueData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }
}

class EntranceTestVerificationQueueData {
  final String? verificationMethod;
  final int? pendingCount;
  final int? verifiedCount;
  final List<EntranceTestPendingQueueItem>? pendingQueue;
  final List<EntranceTestRecentVerifiedItem>? recentVerified;

  EntranceTestVerificationQueueData({
    this.verificationMethod,
    this.pendingCount,
    this.verifiedCount,
    this.pendingQueue,
    this.recentVerified,
  });

  factory EntranceTestVerificationQueueData.fromJson(Map<String, dynamic> json) {
    return EntranceTestVerificationQueueData(
      verificationMethod: json['verification_method']?.toString(),
      pendingCount: json['pending_count'] is int
          ? json['pending_count'] as int
          : int.tryParse(json['pending_count']?.toString() ?? ''),
      verifiedCount: json['verified_count'] is int
          ? json['verified_count'] as int
          : int.tryParse(json['verified_count']?.toString() ?? ''),
      pendingQueue: (json['pending_queue'] as List<dynamic>?)
          ?.map((e) => EntranceTestPendingQueueItem.fromJson(e as Map<String, dynamic>))
          .toList(),
      recentVerified: (json['recent_verified'] as List<dynamic>?)
          ?.map((e) => EntranceTestRecentVerifiedItem.fromJson(e as Map<String, dynamic>))
          .toList(),
    );
  }
}

class EntranceTestRecentVerifiedItem {
  final int? verificationId;
  final String? status;
  final String? verifiedVia;
  final String? verifiedAt;
  final String? refNumber;
  final String? fullName;
  final String? className;

  EntranceTestRecentVerifiedItem({
    this.verificationId,
    this.status,
    this.verifiedVia,
    this.verifiedAt,
    this.refNumber,
    this.fullName,
    this.className,
  });

  factory EntranceTestRecentVerifiedItem.fromJson(Map<String, dynamic> json) {
    return EntranceTestRecentVerifiedItem(
      verificationId: json['verification_id'] is int
          ? json['verification_id'] as int
          : int.tryParse(json['verification_id']?.toString() ?? ''),
      status: json['status']?.toString(),
      verifiedVia: json['verified_via']?.toString(),
      verifiedAt: json['verified_at']?.toString(),
      refNumber: json['ref_number']?.toString(),
      fullName: json['full_name']?.toString(),
      className: json['class_name']?.toString(),
    );
  }
}

class EntranceTestPendingQueueItem {
  final int? verificationId;
  final String? verificationCode;
  final String? expiresAt;
  final int? registrationId;
  final String? refNumber;
  final String? fullName;
  final String? fatherName;
  final String? fatherMobile;
  final String? className;
  final String? streamName;
  final EntranceTestAssignedTeacher? assignedTeacher;
  final String? examPattern;
  final num? durationMinutes;

  EntranceTestPendingQueueItem({
    this.verificationId,
    this.verificationCode,
    this.expiresAt,
    this.registrationId,
    this.refNumber,
    this.fullName,
    this.fatherName,
    this.fatherMobile,
    this.className,
    this.streamName,
    this.assignedTeacher,
    this.examPattern,
    this.durationMinutes,
  });

  factory EntranceTestPendingQueueItem.fromJson(Map<String, dynamic> json) {
    return EntranceTestPendingQueueItem(
      verificationId: json['verification_id'] is int
          ? json['verification_id'] as int
          : int.tryParse(json['verification_id']?.toString() ?? ''),
      verificationCode: json['verification_code']?.toString(),
      expiresAt: json['expires_at']?.toString(),
      registrationId: json['registration_id'] is int
          ? json['registration_id'] as int
          : int.tryParse(json['registration_id']?.toString() ?? ''),
      refNumber: json['ref_number']?.toString(),
      fullName: json['full_name']?.toString(),
      fatherName: json['father_name']?.toString(),
      fatherMobile: json['father_mobile']?.toString(),
      className: json['class_name']?.toString(),
      streamName: json['stream_name']?.toString(),
      assignedTeacher: json['assigned_teacher'] != null && json['assigned_teacher'] is Map<String, dynamic>
          ? EntranceTestAssignedTeacher.fromJson(json['assigned_teacher'] as Map<String, dynamic>)
          : null,
      examPattern: json['exam_pattern']?.toString(),
      durationMinutes: json['duration_minutes'] is num
          ? json['duration_minutes'] as num
          : num.tryParse(json['duration_minutes']?.toString() ?? ''),
    );
  }
}

class EntranceTestAssignedTeacher {
  final int? id;
  final String? name;
  final String? uid;

  EntranceTestAssignedTeacher({
    this.id,
    this.name,
    this.uid,
  });

  factory EntranceTestAssignedTeacher.fromJson(Map<String, dynamic> json) {
    return EntranceTestAssignedTeacher(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      name: json['name']?.toString(),
      uid: json['uid']?.toString(),
    );
  }
}

// ============================================================================
// STORE ADMISSION REGISTRATION RESPONSE MODEL (POST admission-registrations)
// ============================================================================

class StoreAdmissionRegistrationResponseModel {
  final bool? success;
  final String? message;
  final AdmissionRegistrationItem? data;

  StoreAdmissionRegistrationResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory StoreAdmissionRegistrationResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return StoreAdmissionRegistrationResponseModel(
      success: parsedSuccess,
      message: json['message']?.toString(),
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? AdmissionRegistrationItem.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}

// ============================================================================
// VERIFY CANDIDATE RESPONSE MODELS (POST entrance-test/verification/verify)
// ============================================================================

class VerifyCandidateResponseModel {
  final bool? success;
  final String? message;
  final VerifyCandidateData? data;

  VerifyCandidateResponseModel({
    this.success,
    this.message,
    this.data,
  });

  factory VerifyCandidateResponseModel.fromJson(Map<String, dynamic> json) {
    final rawSuccess = json['success'];
    bool parsedSuccess = false;
    if (rawSuccess == true || rawSuccess == 1 || rawSuccess.toString().toLowerCase() == 'true') {
      parsedSuccess = true;
    }
    return VerifyCandidateResponseModel(
      success: parsedSuccess,
      message: json['message']?.toString(),
      data: json['data'] != null && json['data'] is Map<String, dynamic>
          ? VerifyCandidateData.fromJson(json['data'] as Map<String, dynamic>)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'success': success,
      'message': message,
    };
  }
}

class VerifyCandidateData {
  final int? verificationId;
  final String? verifiedVia;
  final String? verifiedAt;
  final VerifyCandidateRegistrationInfo? registration;

  VerifyCandidateData({
    this.verificationId,
    this.verifiedVia,
    this.verifiedAt,
    this.registration,
  });

  factory VerifyCandidateData.fromJson(Map<String, dynamic> json) {
    return VerifyCandidateData(
      verificationId: json['verification_id'] is int
          ? json['verification_id'] as int
          : int.tryParse(json['verification_id']?.toString() ?? ''),
      verifiedVia: json['verified_via']?.toString(),
      verifiedAt: json['verified_at']?.toString(),
      registration: json['registration'] != null && json['registration'] is Map<String, dynamic>
          ? VerifyCandidateRegistrationInfo.fromJson(json['registration'] as Map<String, dynamic>)
          : null,
    );
  }
}

class VerifyCandidateRegistrationInfo {
  final int? id;
  final String? refNumber;
  final String? fullName;
  final String? className;

  VerifyCandidateRegistrationInfo({
    this.id,
    this.refNumber,
    this.fullName,
    this.className,
  });

  factory VerifyCandidateRegistrationInfo.fromJson(Map<String, dynamic> json) {
    return VerifyCandidateRegistrationInfo(
      id: json['id'] is int ? json['id'] as int : int.tryParse(json['id']?.toString() ?? ''),
      refNumber: json['ref_number']?.toString(),
      fullName: json['full_name']?.toString(),
      className: json['class_name']?.toString(),
    );
  }
}
