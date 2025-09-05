class SalaryDetails {
  String? salaryDetailsId;
  String? ctc;
  String? netSalary;
  String? name;
  String? organizationEmployeeId;
  String? salaryMonth;
  String? salaryYear;
  String? employeeId;
  String? departmentId;
  String? department;
  String? designationId;
  String? designation;
  String? totalSalary;
  String? excludedAmountFromDeduction;
  int? totalLeaves;
  String? daysPayable;

  SalaryDetails(
      {this.salaryDetailsId,
      this.ctc,
      this.netSalary,
      this.name,
      this.organizationEmployeeId,
      this.salaryMonth,
      this.salaryYear,
      this.employeeId,
      this.departmentId,
      this.department,
      this.designationId,
      this.designation,
      this.totalSalary,
      this.excludedAmountFromDeduction,
      this.totalLeaves,
      this.daysPayable});
}
