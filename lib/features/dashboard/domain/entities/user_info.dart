class UserInfo {
  final String? employeeId;
  final String? designation;
  final String? departments;
  final String? email;
  final String name;
  final String firstName;
  final String lastName;
  final List<String> skillsList;
  final String profileImage;

  const UserInfo({
    this.employeeId,
    this.designation,
    this.departments,
    this.email,
    this.name = '',
    this.firstName = '',
    this.lastName = '',
    required this.skillsList,
    this.profileImage = '',
  });
}
