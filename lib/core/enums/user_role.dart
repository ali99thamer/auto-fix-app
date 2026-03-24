enum UserRole {
  all,
  admin,
  engineer,
  technician,
  customer,
  manager;

  String get value {
    switch (this) {
      case UserRole.all:
        return "ALL";
      case UserRole.admin:
        return 'ADMIN';
      case UserRole.customer:
        return "CUSTOMER";
      case UserRole.engineer:
        return "ENGINEER";
      case UserRole.technician:
        return "TECHNICIAN";
      case UserRole.manager:
        return "MANAGER";
    }
  }

  static UserRole fromString(String role) {
    switch (role.toUpperCase()) {
      case "ADMIN":
        return UserRole.admin;
      case "TECHNICIAN":
        return UserRole.technician;
      case "CUSTOMER":
        return UserRole.customer;
      case "ENGINEER":
        return UserRole.engineer;
      case "MANAGER":
        return UserRole.manager;
      case "ALL":
        return UserRole.all;
      default:
        throw ArgumentError("Invalid User Role ${role}");
    }
  }
}
