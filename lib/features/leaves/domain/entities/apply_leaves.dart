class ApplyLeaves {
  final String employeeId;
  final String startDate;
  final String endDate;
  final String leaveType;
  final int halfDay;
  final int medicalCertificateRequired;
  final String reason;
  final String? medicalCertificate;

  ApplyLeaves({
    required this.employeeId,
    required this.startDate,
    required this.endDate,
    required this.leaveType,
    required this.halfDay,
    required this.medicalCertificateRequired,
    required this.reason,
    this.medicalCertificate,
  });
}
