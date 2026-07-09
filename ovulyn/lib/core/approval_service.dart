class ApprovalRequest {
  final String id;
  final String actionName;
  final String requestedBy;
  final String target;
  final DateTime requestedAt;
  bool isApproved;

  ApprovalRequest({
    required this.id,
    required this.actionName,
    required this.requestedBy,
    required this.target,
    required this.requestedAt,
    this.isApproved = false,
  });
}

class ApprovalService {
  static final ApprovalService _instance = ApprovalService._internal();
  factory ApprovalService() => _instance;
  ApprovalService._internal();

  // Mock database of pending approval requests
  final List<ApprovalRequest> _pendingRequests = [];

  List<ApprovalRequest> get pendingRequests => List.unmodifiable(_pendingRequests);

  /// Submit a request for a sensitive action that requires two-person approval.
  void submitRequest({
    required String actionName,
    required String requestedByRole,
    required String target,
  }) {
    _pendingRequests.add(ApprovalRequest(
      id: 'req_${DateTime.now().millisecondsSinceEpoch}',
      actionName: actionName,
      requestedBy: requestedByRole,
      target: target,
      requestedAt: DateTime.now(),
    ));
  }

  /// Approve and execute the action (mocked)
  void approveRequest(String id) {
    final index = _pendingRequests.indexWhere((req) => req.id == id);
    if (index != -1) {
      _pendingRequests[index].isApproved = true;
      _pendingRequests.removeAt(index);
      // In a real app, this would trigger the actual backend function
    }
  }

  /// Reject the request
  void rejectRequest(String id) {
    _pendingRequests.removeWhere((req) => req.id == id);
  }
}
