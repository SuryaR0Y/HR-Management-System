part of 'root_bloc.dart';

@immutable
sealed class RootState {}

final class RootInitial extends RootState {}

final class BottomActiveIndexState extends RootState {
  final int index;
  BottomActiveIndexState(this.index);
}
