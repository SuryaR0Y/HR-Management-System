import 'package:hrmware/features/salary/domain/entities/salary_details.dart';
import 'package:json_annotation/json_annotation.dart';
part 'salary_details_model.g.dart';

@JsonSerializable(fieldRename: FieldRename.snake)
class SalaryDetailsModel extends SalaryDetails {
  SalaryDetailsModel({
    super.salaryDetailsId,
    super.ctc,
    super.netSalary,
    super.name,
    super.organizationEmployeeId,
    super.salaryMonth,
    super.salaryYear,
    super.employeeId,
    super.departmentId,
    super.department,
    super.designationId,
    super.designation,
    super.totalSalary,
    super.excludedAmountFromDeduction,
    super.totalLeaves,
    super.daysPayable,
    super.endDate,
    super.startDate,
    super.grossSalary,
    super.lopTotal,
    super.lopDeduction,
    super.lopDays,
    super.reimbursements,
    super.deductions,
    super.earnings,
    super.statutoryDeductions,
    super.statutoryEarning,
    super.employeePfContribution,
    super.employerPfContribution,
    super.employeeEsiContribution,
    super.employerEsiContribution,
    super.employeePtaxContribution,
    super.employeeTdsContribution,
    super.unpaidLeavesDays,
    super.unpaidLeavesDeductionAmount,
  });

  factory SalaryDetailsModel.fromJson(Map<String, dynamic> json) => _$SalaryDetailsModelFromJson(json);
}
