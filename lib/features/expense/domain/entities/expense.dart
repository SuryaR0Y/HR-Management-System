class Expense {
  String? reimbursementDetailsUuid;
  String? expenseId;
  String? employeeId;
  String? organizationId;
  String? salaryDetailsId;
  String? reimburseAmount;
  String? amountApproved;
  String? amount;
  String? date;
  String? expenseAttachment;
  String? description;
  String? status;
  String? createdBy;
  String? approvedBy;
  String? approvedAt;
  String? createdAt;
  String? updatedAt;

  Expense(
      {this.reimbursementDetailsUuid,
      this.expenseId,
      this.employeeId,
      this.organizationId,
      this.salaryDetailsId,
      this.reimburseAmount,
      this.amountApproved,
      this.amount,
      this.date,
      this.expenseAttachment,
      this.description,
      this.status,
      this.createdBy,
      this.approvedBy,
      this.approvedAt,
      this.createdAt,
      this.updatedAt});
}
