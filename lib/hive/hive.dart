import 'package:hive/hive.dart';
part 'hive.g.dart';
@HiveType(typeId: 0)
class Vendor extends HiveObject {
  @HiveField(0)
  String name;

  @HiveField(1)
  String email;

  @HiveField(2)
  String phoneNumber;

  @HiveField(3)
  String username;

  @HiveField(4)
  String password; 

  Vendor({
    required this.name,
    required this.email,
    required this.phoneNumber,
    required this.username,
    required this.password,
  });
}

