enum AdminRole {
  superAdmin,
  productAdmin,
  engineeringAdmin,
  medicalAdmin,
  communityAdmin,
  supportAdmin,
  financeAdmin,
  securityAdmin,
  user,
}

class RoleManager {
  static final RoleManager _instance = RoleManager._internal();
  factory RoleManager() => _instance;
  RoleManager._internal();

  // Mocking the current logged in user's role.
  // In a real app, this would come from Supabase / Auth token.
  AdminRole currentUserRole = AdminRole.superAdmin;

  void setRole(AdminRole role) {
    currentUserRole = role;
  }

  bool get canAccessFounderDashboard {
    return currentUserRole != AdminRole.user;
  }

  bool get canViewPrivateHealthData {
    return currentUserRole == AdminRole.superAdmin;
  }

  bool get canManagePayments {
    return currentUserRole == AdminRole.superAdmin || currentUserRole == AdminRole.financeAdmin;
  }

  bool get canManageUsers {
    return currentUserRole == AdminRole.superAdmin || 
           currentUserRole == AdminRole.communityAdmin || 
           currentUserRole == AdminRole.supportAdmin;
  }

  bool get canApproveMedicalContent {
    return currentUserRole == AdminRole.superAdmin || currentUserRole == AdminRole.medicalAdmin;
  }

  bool get canManageFeatureFlags {
    return currentUserRole == AdminRole.superAdmin || 
           currentUserRole == AdminRole.productAdmin || 
           currentUserRole == AdminRole.engineeringAdmin;
  }

  bool get canReleaseThemes {
    return currentUserRole == AdminRole.superAdmin || currentUserRole == AdminRole.productAdmin;
  }

  bool get canManageDeployments {
    return currentUserRole == AdminRole.superAdmin || currentUserRole == AdminRole.engineeringAdmin;
  }
}
