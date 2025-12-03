class ExpenseList {
  int? id;
  String? expenseAttachmentUrl;
  String? type;
  String? description;
  String? date;
  String? attachment;
  String? status;
  String? amount;
  String? createdAt;
  String? updatedAt;
  String? expenseId;

  ExpenseList(
      {this.id,
      this.expenseAttachmentUrl,
      this.type,
      this.description,
      this.date,
      this.attachment,
      this.status,
      this.amount,
      this.createdAt,
      this.updatedAt,
      this.expenseId});
}
