import 'package:flutter/material.dart';
import 'partner_dashboard_screen.dart';

class PartnerConnectScreen extends StatefulWidget {
  const PartnerConnectScreen({super.key});

  @override
  State<PartnerConnectScreen> createState() => _PartnerConnectScreenState();
}

class _PartnerConnectScreenState extends State<PartnerConnectScreen> {
  final _codeController = TextEditingController();
  
  bool _sharePeriodStatus = true;
  bool _shareFertilityWindow = true;
  bool _shareMoodSummary = false;
  bool _sharePregnancyUpdates = false;

  bool get _hasGeneratedCode => _generatedCode != null;
  String? _generatedCode;

  void _generateCode() {
    setState(() {
      _generatedCode = 'OVL-8472-XY';
    });
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    
    return Scaffold(
      appBar: AppBar(
        title: const Text('Partner Connect'),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            const CircleAvatar(
              radius: 50,
              backgroundColor: Color(0xFFF3E8FF), // Light purple
              child: Icon(Icons.favorite, size: 50, color: Color(0xFF7C3AED)),
            ),
            const SizedBox(height: 32),
            Text(
              'Share your cycle with your partner',
              style: theme.textTheme.headlineSmall?.copyWith(fontWeight: FontWeight.bold),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 16),
            Text(
              'By connecting a partner, selected cycle and fertility information may be shared with another individual.',
              style: theme.textTheme.bodyLarge?.copyWith(color: Colors.grey),
              textAlign: TextAlign.center,
            ),
            const SizedBox(height: 32),
            
            if (!_hasGeneratedCode) ...[
              const Text('What would you like to share?', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
              const SizedBox(height: 16),
              _buildConsentCheckbox("Period Status", _sharePeriodStatus, (val) => setState(() => _sharePeriodStatus = val!)),
              _buildConsentCheckbox("Fertility Window", _shareFertilityWindow, (val) => setState(() => _shareFertilityWindow = val!)),
              _buildConsentCheckbox("Mood Summary", _shareMoodSummary, (val) => setState(() => _shareMoodSummary = val!)),
              _buildConsentCheckbox("Pregnancy Updates", _sharePregnancyUpdates, (val) => setState(() => _sharePregnancyUpdates = val!)),
              const SizedBox(height: 24),
              
              ElevatedButton(
                onPressed: (_sharePeriodStatus || _shareFertilityWindow || _shareMoodSummary || _sharePregnancyUpdates) 
                  ? _generateCode 
                  : null,
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                  backgroundColor: theme.colorScheme.primary,
                  foregroundColor: Colors.white,
                  disabledBackgroundColor: Colors.grey.shade300,
                  padding: const EdgeInsets.symmetric(vertical: 16),
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
                ),
                child: const Text('Generate Partner Code', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
              ),
            ] else ...[
              Container(
                padding: const EdgeInsets.all(24),
                decoration: BoxDecoration(
                  color: theme.cardColor,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(color: theme.colorScheme.primary.withOpacity(0.2)),
                  boxShadow: [
                    BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 10, offset: const Offset(0, 4)),
                  ],
                ),
                child: Column(
                  children: [
                    Text('Your Share Code', style: theme.textTheme.titleMedium?.copyWith(color: Colors.grey)),
                    const SizedBox(height: 16),
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 16),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.primary.withOpacity(0.1),
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Text(
                        _generatedCode!,
                        style: theme.textTheme.headlineMedium?.copyWith(
                          fontWeight: FontWeight.bold,
                          color: theme.colorScheme.primary,
                          letterSpacing: 2.0,
                        ),
                      ),
                    ),
                    const SizedBox(height: 24),
                    ElevatedButton.icon(
                      onPressed: () {}, // Share logic
                      icon: const Icon(Icons.share, color: Colors.white),
                      label: const Text('Share Code', style: TextStyle(color: Colors.white)),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.colorScheme.primary,
                        minimumSize: const Size(double.infinity, 50),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                    ),
                  ],
                ),
              ),
            ],
            
            const SizedBox(height: 48),
            const Divider(),
            const SizedBox(height: 24),
            
            Text('Have a partner code?', style: theme.textTheme.titleMedium?.copyWith(fontWeight: FontWeight.bold)),
            const SizedBox(height: 16),
            Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: _codeController,
                    decoration: InputDecoration(
                      hintText: 'Enter code here...',
                      border: OutlineInputBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                  ),
                ),
                const SizedBox(width: 16),
                ElevatedButton(
                  onPressed: () {
                    Navigator.pushReplacement(
                      context,
                      MaterialPageRoute(builder: (_) => const PartnerDashboardScreen()),
                    );
                  },
                  style: ElevatedButton.styleFrom(
                    backgroundColor: theme.colorScheme.secondary,
                    padding: const EdgeInsets.symmetric(vertical: 16, horizontal: 24),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Connect', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold)),
                ),
              ],
            )
          ],
        ),
      ),
    );
  }
  
  Widget _buildConsentCheckbox(String title, bool value, ValueChanged<bool?> onChanged) {
    return CheckboxListTile(
      title: Text(title, style: const TextStyle(fontSize: 15)),
      value: value,
      onChanged: onChanged,
      activeColor: Theme.of(context).colorScheme.primary,
      controlAffinity: ListTileControlAffinity.leading,
      contentPadding: EdgeInsets.zero,
    );
  }
}
