import 'package:equatable/equatable.dart';

class Success extends Equatable {
  final String message;
  const Success(this.message);

  @override
  List<Object?> get props => [];
}

class SuccessMessage extends Success {
  const SuccessMessage(super.message);
}
