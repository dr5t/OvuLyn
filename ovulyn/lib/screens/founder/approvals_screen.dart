import 'package:flutter/material.dart';
import '../../theme/ovulyn_theme.dart';
import '../../core/approval_service.dart';

class ApprovalsScreen extends StatefulWidget {
  const ApprovalsScreen({super.key});

  @override
  State<ApprovalsScreen> createState() => _ApprovalsScreenState();
}

class _ApprovalsScreenState extends State<ApprovalsScreen> {
  final ApprovalService _approvalService = ApprovalService();

  void _handleApprove(ApprovalRequest request) {
    setState(() {
      _approvalService.approveRequest(request.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Approved: ${request.actionName}'), backgroundColor: Colors.green),
    );
  }

  void _handleReject(ApprovalRequest request) {
    setState(() {
      _approvalService.rejectRequest(request.id);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('Rejected: ${request.actionName}'), backgroundColor: Colors.red),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;
    final requests = _approvalService.pendingRequests;

    return Scaffold(
      backgroundColor: theme.background,
      body: requests.isEmpty
          ? Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(Icons.check_circle_outline, size: 64, color: theme.textSecondary.withOpacity(0.5)),
                  const SizedBox(height: 16),
                  Text('No pending approvals', style: TextStyle(color: theme.textSecondary, fontSize: 16)),
                ],
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(24),
              itemCount: requests.length,
              itemBuilder: (context, index) {
                final req = requests[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 16),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: theme.surface,
                    borderRadius: BorderRadius.circular(16),
                    border: Border.all(color: theme.border),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                            decoration: BoxDecoration(
                              color: Colors.amber.withOpacity(0.2),
                              borderRadius: BorderRadius.circular(12),
                            ),
                            child: Text(
                              'Requires Two-Person Auth',
                              style: TextStyle(color: Colors.amber, fontSize: 10, fontWeight: FontWeight.bold),
                            ),
                          ),
                          Text(
                            '${req.requestedAt.hour}:${req.requestedAt.minute.toString().padLeft(2, '0')}',
                            style: TextStyle(color: theme.textSecondary, fontSize: 12),
                          ),
                        ],
                      ),
                      const SizedBox(height: 12),
                      Text(req.actionName, style: TextStyle(color: theme.textPrimary, fontSize: 18, fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Text('Target: ${req.target}', style: TextStyle(color: theme.textSecondary, fontSize: 14)),
                      const SizedBox(height: 4),
                      Text('Requested By: ${req.requestedBy}', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
                      const SizedBox(height: 16),
                      Row(
                        children: [
                          Expanded(
                            child: OutlinedButton(
                              onPressed: () => _handleReject(req),
                              style: OutlinedButton.styleFrom(
                                foregroundColor: Colors.redAccent,
                                side: BorderSide(color: Colors.redAccent.withOpacity(0.5)),
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('REJECT'),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: ElevatedButton(
                              onPressed: () => _handleApprove(req),
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Colors.green,
                                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                              ),
                              child: const Text('APPROVE', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                            ),
                          ),
                        ],
                      )
                    ],
                  ),
                );
              },
            ),
    );
  }
}
