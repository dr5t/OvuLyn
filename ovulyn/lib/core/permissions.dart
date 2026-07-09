class Permissions {
  // Global Access
  static const String accessFounderDashboard = 'access_founder_dashboard';

  // User Management
  static const String viewProfile = 'view_profile';
  static const String deleteUser = 'delete_user';
  static const String banUser = 'ban_user';
  static const String searchUsers = 'search_users';
  
  // Rewards & Monetization
  static const String grantPremium = 'grant_premium';
  static const String grantBadge = 'grant_badge';
  static const String grantAchievement = 'grant_achievement';
  static const String revokeReward = 'revoke_reward';
  
  // Finance
  static const String viewPayments = 'view_payments';
  static const String processRefund = 'process_refund';
  static const String viewFinancialReports = 'view_financial_reports';

  // Engineering & Product
  static const String deployCode = 'deploy_code';
  static const String manageFeatureFlags = 'manage_feature_flags';
  static const String releaseThemes = 'release_themes';
  static const String releaseStories = 'release_stories';
  static const String manageApiConfig = 'manage_api_config';
  static const String emergencyKillSwitches = 'emergency_kill_switches';
  
  // Health & Medical
  static const String viewPrivateHealthData = 'view_private_health_data';
  static const String approveMedicalContent = 'approve_medical_content';
  
  // Security & Audit
  static const String viewAuditLogs = 'view_audit_logs';
  static const String viewSecurityLogs = 'view_security_logs';
  static const String manageRoles = 'manage_roles';
  
  // Community & Support
  static const String moderateCommunity = 'moderate_community';
  static const String handleSupportTickets = 'handle_support_tickets';
}
