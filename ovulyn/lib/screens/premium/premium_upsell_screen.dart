import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../core/theme_provider.dart';
import '../../core/razorpay_service.dart';
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'dart:developer';

class PremiumUpsellScreen extends StatefulWidget {
  const PremiumUpsellScreen({super.key});

  @override
  State<PremiumUpsellScreen> createState() => _PremiumUpsellScreenState();
}

class _PremiumUpsellScreenState extends State<PremiumUpsellScreen> {
  int _selectedPlanIndex = 2; // Default to Annual

  final List<Map<String, dynamic>> _plans = [
    {
      'title': 'Monthly',
      'price': '₹199',
      'amount': 19900,
      'subtitle': 'per month',
      'desc': 'Flexible plan, cancel anytime',
    },
    {
      'title': 'Quarterly',
      'price': '₹499',
      'amount': 49900,
      'subtitle': 'every 3 months',
      'desc': 'Save 16% on medium-term tracking',
    },
    {
      'title': 'Annual',
      'price': '₹1,499',
      'amount': 149900,
      'subtitle': 'per year',
      'desc': 'Best Seller · Save 37%',
    },
    {
      'title': 'Lifetime',
      'price': '₹3,999',
      'amount': 399900,
      'subtitle': 'one-time payment',
      'desc': 'Lifetime access to all future updates',
    },
  ];

  @override
  void initState() {
    super.initState();
    RazorpayService.instance.initialize(
      onSuccess: _handlePaymentSuccess,
      onFailure: _handlePaymentFailure,
    );
  }

  @override
  void dispose() {
    RazorpayService.instance.dispose();
    super.dispose();
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) async {
    log('Payment success callback inside UI: ${response.paymentId}');
    
    // Instantly grant access locally
    final themeProvider = Provider.of<ThemeProvider>(context, listen: false);
    themeProvider.upgradeToPro();

    // Trigger Supabase update in background (fire-and-forget)
    RazorpayService.upgradeUserToPro().catchError((e) {
      log('Background Supabase tier update failed: $e');
      return false;
    });

    if (mounted) {
      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (context) => AlertDialog(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
          title: const Row(
            children: [
              Icon(Icons.stars, color: Colors.amber, size: 28),
              SizedBox(width: 10),
              Expanded(
                child: Text('Welcome to OvuPro+!'),
              ),
            ],
          ),
          content: const Text(
            'Your payment was successful and your account has been upgraded to OvuPro+.\n\nEnjoy AI Cycle Twin™, Vision analysis, and more!',
          ),
          actions: [
            TextButton(
              onPressed: () {
                Navigator.pop(context); // Close dialog
                Navigator.pop(context); // Close upsell screen
              },
              child: const Text('Let\'s Go!'),
            ),
          ],
        ),
      );
    }
  }

  void _handlePaymentFailure(PaymentFailureResponse response) {
    log('Payment failure callback inside UI: ${response.message}');
    if (mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(
          backgroundColor: Colors.redAccent,
          content: Text('Payment Failed: ${response.message ?? "User cancelled checkout"}'),
        ),
      );
    }
  }

  void _startPayment() {
    final selectedPlan = _plans[_selectedPlanIndex];
    RazorpayService.instance.startCheckout(
      amountInPaise: selectedPlan['amount'],
      name: 'OvuPro+ Subscription',
      description: '${selectedPlan['title']} Subscription',
      email: 'user@ovulyn.com',
      contact: '9999999999',
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final isDark = theme.brightness == Brightness.dark;

    return Scaffold(
      backgroundColor: isDark ? const Color(0xFF0F0F1A) : const Color(0xFFF8F7FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: Icon(Icons.close_rounded, color: isDark ? Colors.white60 : Colors.grey.shade700),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Header Image/Gradient
            Container(
              height: 280,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary.withOpacity(0.85),
                    theme.colorScheme.secondary.withOpacity(0.85),
                  ],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: const BorderRadius.only(
                  bottomLeft: Radius.circular(40),
                  bottomRight: Radius.circular(40),
                ),
              ),
              child: SafeArea(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.2),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(Icons.diamond_rounded, size: 54, color: Colors.white),
                    ),
                    const SizedBox(height: 12),
                    const Text(
                      'OvuPro+',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2.0,
                      ),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Your Personal Reproductive Health Coach',
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white70,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 24),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Unlock Premium Features',
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1D1A24)),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    'Get deep, science-backed insights customized to you.',
                    style: TextStyle(fontSize: 14, color: isDark ? Colors.white54 : Colors.grey.shade600),
                  ),
                  const SizedBox(height: 24),
                  
                  _buildSimpleFeatureRow('🧠', 'AI Cycle Twin™ Prediction'),
                  _buildSimpleFeatureRow('📸', 'Vision-Powered Skin Breakout Analysis'),
                  _buildSimpleFeatureRow('🔮', 'Confidential Partner Connection Mode'),
                  _buildSimpleFeatureRow('🌙', 'Daily Personalized Empathetic Guidance'),
                  
                  const Divider(height: 48),
                  
                  Center(
                    child: Text(
                      'Choose Your Plan',
                      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: isDark ? Colors.white : const Color(0xFF1D1A24)),
                    ),
                  ),
                  const SizedBox(height: 16),
                  
                  // Bento plan grid
                  ListView.separated(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    itemCount: _plans.length,
                    separatorBuilder: (_, __) => const SizedBox(height: 12),
                    itemBuilder: (context, index) {
                      final plan = _plans[index];
                      final isSelected = _selectedPlanIndex == index;
                      final isBestValue = index == 2;
                      
                      return GestureDetector(
                        onTap: () {
                          setState(() {
                            _selectedPlanIndex = index;
                          });
                        },
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 200),
                          padding: const EdgeInsets.all(16),
                          decoration: BoxDecoration(
                            color: isSelected 
                                ? theme.colorScheme.primary.withOpacity(isDark ? 0.15 : 0.08)
                                : (isDark ? Colors.white.withOpacity(0.04) : Colors.white),
                            borderRadius: BorderRadius.circular(18),
                            border: Border.all(
                              color: isSelected 
                                  ? theme.colorScheme.primary
                                  : (isDark ? Colors.white10 : Colors.grey.shade200),
                              width: isSelected ? 2 : 1,
                            ),
                          ),
                          child: Row(
                            children: [
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Row(
                                      children: [
                                        Text(
                                          plan['title'],
                                          style: TextStyle(
                                            fontWeight: FontWeight.w700,
                                            fontSize: 16,
                                            color: isDark ? Colors.white : const Color(0xFF1D1A24),
                                          ),
                                        ),
                                        if (isBestValue) ...[
                                          const SizedBox(width: 8),
                                          Container(
                                            padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                            decoration: BoxDecoration(
                                              color: theme.colorScheme.primary,
                                              borderRadius: BorderRadius.circular(6),
                                            ),
                                            child: const Text(
                                              'BEST VALUE',
                                              style: TextStyle(color: Colors.white, fontSize: 9, fontWeight: FontWeight.bold),
                                            ),
                                          ),
                                        ],
                                      ],
                                    ),
                                    const SizedBox(height: 4),
                                    Text(
                                      plan['desc'],
                                      style: TextStyle(
                                        fontSize: 12,
                                        color: isDark ? Colors.white54 : Colors.grey.shade600,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              Column(
                                crossAxisAlignment: CrossAxisAlignment.end,
                                children: [
                                  Text(
                                    plan['price'],
                                    style: TextStyle(
                                      fontWeight: FontWeight.w800,
                                      fontSize: 20,
                                      color: isDark ? Colors.white : const Color(0xFF1D1A24),
                                    ),
                                  ),
                                  Text(
                                    plan['subtitle'],
                                    style: TextStyle(
                                      fontSize: 11,
                                      color: isDark ? Colors.white38 : Colors.grey.shade500,
                                    ),
                                  ),
                                ],
                              ),
                            ],
                          ),
                        ),
                      );
                    },
                  ),
                  
                  const SizedBox(height: 36),
                  
                  ElevatedButton(
                    onPressed: _startPayment,
                    style: ElevatedButton.styleFrom(
                      minimumSize: const Size.fromHeight(56),
                      backgroundColor: theme.colorScheme.primary,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(vertical: 18),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      elevation: 4,
                    ),
                    child: Text(
                      'Subscribe to ${_plans[_selectedPlanIndex]['title']}',
                      style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                    ),
                  ),
                  
                  const SizedBox(height: 16),
                  const Center(
                    child: Text(
                      'Cancel anytime. Powered by Razorpay secure gateway.',
                      style: TextStyle(fontSize: 11, color: Colors.grey),
                    ),
                  ),
                  const SizedBox(height: 32),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSimpleFeatureRow(String emoji, String title) {
    final isDark = Theme.of(context).brightness == Brightness.dark;
    return Padding(
      padding: const EdgeInsets.only(bottom: 14.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              color: isDark ? Colors.white.withOpacity(0.04) : Colors.grey.shade100,
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(emoji, style: const TextStyle(fontSize: 18)),
          ),
          const SizedBox(width: 14),
          Expanded(
            child: Text(
              title,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: isDark ? Colors.white70 : const Color(0xFF1D1A24),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
