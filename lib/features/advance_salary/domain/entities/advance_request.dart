class AdvanceRequest {
  double? amount;
  String? employeeId;
  String? returnType;
  String? repaymentPlan;
  int? installments;
  String? firstDeductionMonth;
  String? disbursementDate;
  String? reason;
  String? attachment;

  AdvanceRequest({
    this.amount,
    this.employeeId,
    this.returnType,
    this.repaymentPlan,
    this.installments,
    this.firstDeductionMonth,
    this.disbursementDate,
    this.reason,
    this.attachment,
  });
}
