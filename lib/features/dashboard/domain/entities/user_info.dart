class UserInfo {
  final String? organizationEmployeeId;
  final String? designation;
  final String? departments;
  final String? email;
  final String name;
  final List<String> skillsList;
  final String profileImage;

  const UserInfo({
    this.organizationEmployeeId,
    this.designation,
    this.departments,
    this.email,
    this.name = '',
    required this.skillsList,
    this.profileImage = '',
  });
}
