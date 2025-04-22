import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String access;
  final String refresh;

  const User({required this.access, required this.refresh});

  @override
  List<Object?> get props => [access, refresh];
}
