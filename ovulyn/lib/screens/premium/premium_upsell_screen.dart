import 'package:flutter/material.dart';

class PremiumUpsellScreen extends StatelessWidget {
  const PremiumUpsellScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      backgroundColor: theme.scaffoldBackgroundColor,
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close),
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
              height: 300,
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: [
                    theme.colorScheme.primary.withOpacity(0.8),
                    theme.colorScheme.secondary.withOpacity(0.8),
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
                      child: const Icon(Icons.diamond, size: 64, color: Colors.white),
                    ),
                    const SizedBox(height: 16),
                    const Text(
                      'OvuPro+',
                      style: TextStyle(
                        fontSize: 32,
                        fontWeight: FontWeight.bold,
                        color: Colors.white,
                        letterSpacing: 2.0,
                      ),
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Your Personal Health Coach',
                      style: TextStyle(
                        fontSize: 16,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                  ],
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Upgrade to OvuPro+',
                    style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 8),
                  const Text(
                    'Understand your body like never before.',
                    style: TextStyle(fontSize: 16, height: 1.5, color: Colors.grey),
                    textAlign: TextAlign.left,
                  ),
                  const SizedBox(height: 32),
                  
                  _buildSimpleFeatureRow('✨', 'AI Cycle Twin™'),
                  _buildSimpleFeatureRow('✨', 'Unlimited Insights'),
                  _buildSimpleFeatureRow('✨', 'Premium Fertility Tracking'),
                  _buildSimpleFeatureRow('✨', 'Doctor Reports'),
                  _buildSimpleFeatureRow('✨', 'Cycle Replay Stories'),
                  _buildSimpleFeatureRow('✨', 'Couple Mode+'),
                  _buildSimpleFeatureRow('✨', 'Pregnancy Suite'),
                  _buildSimpleFeatureRow('✨', 'Advanced Analytics'),
                  
                  const SizedBox(height: 32),
                  
                  const Center(
                    child: Text(
                      'Compare Plans',
                      style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                    ),
                  ),
                  const SizedBox(height: 24),
                  
                  Row(
                    children: [
                      const Expanded(flex: 3, child: SizedBox()),
                      const Expanded(flex: 1, child: Center(child: Text('Free', style: TextStyle(fontWeight: FontWeight.bold, color: Colors.grey)))),
                      Expanded(flex: 1, child: Center(child: Text('OvuPro+', style: TextStyle(fontWeight: FontWeight.bold, color: theme.colorScheme.primary)))),
                    ],
                  ),
                  const Divider(height: 32),
                  
                  _buildCompareRow(context, 'Period & Symptom Tracking', true, true),
                  _buildCompareRow(context, 'Basic Fertility Prediction', true, true),
                  _buildCompareRow(context, 'Partner Connection', true, true),
                  _buildCompareRow(context, 'Basic AI Chat (Limited)', true, true),
                  _buildCompareRow(context, 'AI Health Journal', false, true),
                  _buildCompareRow(context, 'Symptom Camera (Vision AI)', false, true),
                  _buildCompareRow(context, 'Ovulyn Journey Timeline', false, true),
                  _buildCompareRow(context, 'Advanced Analytics & Insights', false, true),
                  
                  const SizedBox(height: 48),
                  
                  // Pricing Cards
                  _buildPricingCard(
                    context: context,
                    title: 'Annual (Best Seller)',
                    price: '₹1,499',
                    subtitle: 'per year (Save 37%)',
                    isSelected: true,
                  ),
                  const SizedBox(height: 12),
                  _buildPricingCard(
                    context: context,
                    title: 'Quarterly',
                    price: '₹499',
                    subtitle: 'every 3 months',
                    isSelected: false,
                  ),
                  const SizedBox(height: 12),
                  _buildPricingCard(
                    context: context,
                    title: 'Monthly',
                    price: '₹199',
                    subtitle: 'per month',
                    isSelected: false,
                  ),
                  const SizedBox(height: 12),
                  _buildPricingCard(
                    context: context,
                    title: 'Lifetime Launch Offer',
                    price: '₹3,999',
                    subtitle: 'one-time payment',
                    isSelected: false,
                  ),
                  
                  const SizedBox(height: 32),
                  
                  ElevatedButton(
                    onPressed: () {
                      // Subscription logic
                      Navigator.pop(context);
                      ScaffoldMessenger.of(context).showSnackBar(
                        const SnackBar(content: Text('Welcome to OvuPro+!')),
                      );
                    },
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
                    child: const Text('Start 7-Day Free Trial', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                  ),
                  
                  const SizedBox(height: 16),
                  
                  const Center(
                    child: Text(
                      'Cancel anytime. Subscription auto-renews.',
                      style: TextStyle(fontSize: 12, color: Colors.grey),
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

  Widget _buildCompareRow(BuildContext context, String feature, bool inFree, bool inPro) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12.0),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(feature, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w500)),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Icon(
                inFree ? Icons.check_circle : Icons.remove,
                color: inFree ? Colors.green : Colors.grey.shade300,
                size: 20,
              ),
            ),
          ),
          Expanded(
            flex: 1,
            child: Center(
              child: Icon(
                inPro ? Icons.check_circle : Icons.remove,
                color: inPro ? Theme.of(context).colorScheme.primary : Colors.grey.shade300,
                size: 20,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSimpleFeatureRow(String emoji, String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(emoji, style: const TextStyle(fontSize: 20)),
          const SizedBox(width: 16),
          Expanded(
            child: Text(
              title,
              style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildFeatureRow(BuildContext context, IconData icon, String title, String description) {
    final theme = Theme.of(context);
    return Padding(
      padding: const EdgeInsets.only(bottom: 24.0),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: theme.colorScheme.primary.withOpacity(0.1),
              shape: BoxShape.circle,
            ),
            child: Icon(icon, color: theme.colorScheme.primary, size: 28),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
                const SizedBox(height: 4),
                Text(description, style: TextStyle(fontSize: 14, color: Colors.grey.shade600, height: 1.4)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildPricingCard({
    required BuildContext context,
    required String title,
    required String price,
    required String subtitle,
    required bool isSelected,
  }) {
    final theme = Theme.of(context);
    return GestureDetector(
      onTap: () {},
      child: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: isSelected ? theme.colorScheme.primary.withOpacity(0.1) : theme.cardColor,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSelected ? theme.colorScheme.primary : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
        ),
        child: Column(
          children: [
            if (isSelected)
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
                decoration: BoxDecoration(
                  color: theme.colorScheme.primary,
                  borderRadius: BorderRadius.circular(8),
                ),
                child: const Text('BEST VALUE', style: TextStyle(color: Colors.white, fontSize: 10, fontWeight: FontWeight.bold)),
              ),
            if (isSelected) const SizedBox(height: 8),
            Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 8),
            Text(price, style: const TextStyle(fontSize: 24, fontWeight: FontWeight.bold)),
            const SizedBox(height: 4),
            Text(subtitle, style: TextStyle(fontSize: 12, color: Colors.grey.shade600), textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
