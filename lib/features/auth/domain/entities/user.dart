import 'package:equatable/equatable.dart';

class User extends Equatable {
  final String id;
  final String userName;
  final String firstName;

  const User({
    required this.id,
    required this.userName,
    required this.firstName,
  });

  @override
  List<Object?> get props => [id, userName, firstName];
}
