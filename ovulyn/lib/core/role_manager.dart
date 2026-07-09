import 'permissions.dart';

enum AdminRole {
  superAdmin,
  developerAdmin,
  productAdmin,
  financeManager,
  securityAdmin,
  medicalReviewer,
  accountAssociate,
  customerSupport,
  communityModerator,
  user,
}

class RoleManager {
  static final RoleManager _instance = RoleManager._internal();
  factory RoleManager() => _instance;
  RoleManager._internal();

  // Mocking the current logged in user's role.
  AdminRole currentUserRole = AdminRole.superAdmin; // Change to test different roles

  void setRole(AdminRole role) {
    currentUserRole = role;
  }

  // The central permission matrix
  static final Map<AdminRole, List<String>> _rolePermissions = {
    AdminRole.superAdmin: [
      Permissions.accessFounderDashboard,
      Permissions.viewProfile, Permissions.deleteUser, Permissions.banUser, Permissions.searchUsers,
      Permissions.grantPremium, Permissions.grantBadge, Permissions.grantAchievement, Permissions.revokeReward,
      Permissions.viewPayments, Permissions.processRefund, Permissions.viewFinancialReports,
      Permissions.deployCode, Permissions.manageFeatureFlags, Permissions.releaseThemes, Permissions.releaseStories,
      Permissions.manageApiConfig, Permissions.emergencyKillSwitches,
      Permissions.viewPrivateHealthData, Permissions.approveMedicalContent,
      Permissions.viewAuditLogs, Permissions.viewSecurityLogs, Permissions.manageRoles,
      Permissions.moderateCommunity, Permissions.handleSupportTickets,
    ],
    AdminRole.developerAdmin: [
      Permissions.accessFounderDashboard,
      Permissions.deployCode, Permissions.manageFeatureFlags, Permissions.releaseThemes, Permissions.releaseStories,
      Permissions.manageApiConfig, Permissions.viewAuditLogs, Permissions.searchUsers,
    ],
    AdminRole.productAdmin: [
      Permissions.accessFounderDashboard,
      Permissions.grantPremium, Permissions.grantBadge, Permissions.grantAchievement,
      Permissions.releaseThemes, Permissions.releaseStories, Permissions.searchUsers, Permissions.viewProfile,
    ],
    AdminRole.financeManager: [
      Permissions.accessFounderDashboard,
      Permissions.viewPayments, Permissions.processRefund, Permissions.viewFinancialReports,
    ],
    AdminRole.accountAssociate: [
      Permissions.accessFounderDashboard,
      Permissions.searchUsers, Permissions.viewProfile, Permissions.handleSupportTickets,
    ],
    AdminRole.customerSupport: [
      Permissions.accessFounderDashboard,
      Permissions.handleSupportTickets,
    ],
    AdminRole.medicalReviewer: [
      Permissions.accessFounderDashboard,
      Permissions.approveMedicalContent,
    ],
    AdminRole.communityModerator: [
      Permissions.accessFounderDashboard,
      Permissions.moderateCommunity,
    ],
    AdminRole.securityAdmin: [
      Permissions.accessFounderDashboard,
      Permissions.viewSecurityLogs, Permissions.banUser, Permissions.searchUsers,
    ],
    AdminRole.user: [],
  };

  bool hasPermission(String permission) {
    final permissionsForRole = _rolePermissions[currentUserRole] ?? [];
    return permissionsForRole.contains(permission);
  }
}
