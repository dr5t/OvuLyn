import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../theme/ovulyn_theme.dart';

class GiftCodeGeneratorScreen extends StatefulWidget {
  const GiftCodeGeneratorScreen({super.key});

  @override
  State<GiftCodeGeneratorScreen> createState() => _GiftCodeGeneratorScreenState();
}

class _GiftCodeGeneratorScreenState extends State<GiftCodeGeneratorScreen> {
  String _selectedReward = 'Theme: Sakura Bloom';
  int _quantity = 10;
  bool _isGenerating = false;
  List<String> _generatedCodes = [];

  final List<String> _availableRewards = [
    'Theme: Sakura Bloom',
    'Theme: Cosmic Galaxy',
    'Theme: Winter Frost',
    'Icon: Black Diamond',
    'Icon: Legacy Gold',
    'Subscription: 1 Month Premium',
    'Subscription: 1 Year Premium',
  ];

  String _generateRandomCode() {
    const chars = 'ABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789';
    final rnd = Random();
    String generateBlock() => String.fromCharCodes(Iterable.generate(4, (_) => chars.codeUnitAt(rnd.nextInt(chars.length))));
    return 'OVU-${generateBlock()}-${generateBlock()}';
  }

  Future<void> _generateCodes() async {
    setState(() {
      _isGenerating = true;
      _generatedCodes = [];
    });

    // Simulate backend call
    await Future.delayed(const Duration(milliseconds: 1200));

    final newCodes = List.generate(_quantity, (_) => _generateRandomCode());

    setState(() {
      _generatedCodes = newCodes;
      _isGenerating = false;
    });

    HapticFeedback.heavyImpact();
  }

  void _copyAllToClipboard() {
    if (_generatedCodes.isEmpty) return;
    
    final text = _generatedCodes.join('\n');
    Clipboard.setData(ClipboardData(text: text));
    
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('All codes copied to clipboard!'),
        behavior: SnackBarBehavior.floating,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context).extension<OvulynTheme>()!;

    return Scaffold(
      backgroundColor: theme.background,
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // Controls Card
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: theme.surfaceElevated,
                borderRadius: BorderRadius.circular(16),
                border: Border.all(color: theme.border),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    'Generate Unique Codes',
                    style: TextStyle(
                      color: theme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'Create single-use codes for giveaways and promotions.',
                    style: TextStyle(color: theme.textSecondary, fontSize: 14),
                  ),
                  const SizedBox(height: 24),
                  
                  // Reward Dropdown
                  Text('Reward Type', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
                  const SizedBox(height: 8),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 16),
                    decoration: BoxDecoration(
                      color: theme.surface,
                      borderRadius: BorderRadius.circular(12),
                      border: Border.all(color: theme.border),
                    ),
                    child: DropdownButtonHideUnderline(
                      child: DropdownButton<String>(
                        isExpanded: true,
                        value: _selectedReward,
                        dropdownColor: theme.surfaceElevated,
                        icon: Icon(Icons.keyboard_arrow_down, color: theme.textSecondary),
                        style: TextStyle(color: theme.textPrimary, fontSize: 16),
                        onChanged: (String? newValue) {
                          if (newValue != null) {
                            setState(() => _selectedReward = newValue);
                          }
                        },
                        items: _availableRewards.map<DropdownMenuItem<String>>((String value) {
                          return DropdownMenuItem<String>(
                            value: value,
                            child: Text(value),
                          );
                        }).toList(),
                      ),
                    ),
                  ),
                  const SizedBox(height: 20),

                  // Quantity Slider
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text('Quantity', style: TextStyle(color: theme.textSecondary, fontSize: 12)),
                      Text('$_quantity Codes', style: TextStyle(color: theme.primary, fontWeight: FontWeight.bold)),
                    ],
                  ),
                  SliderTheme(
                    data: SliderThemeData(
                      activeTrackColor: theme.primary,
                      inactiveTrackColor: theme.border,
                      thumbColor: theme.primary,
                      overlayColor: theme.primary.withValues(alpha: 0.2),
                    ),
                    child: Slider(
                      value: _quantity.toDouble(),
                      min: 1,
                      max: 100,
                      divisions: 99,
                      onChanged: (val) => setState(() => _quantity = val.toInt()),
                    ),
                  ),
                  const SizedBox(height: 16),

                  // Generate Button
                  SizedBox(
                    width: double.infinity,
                    child: ElevatedButton(
                      onPressed: _isGenerating ? null : _generateCodes,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: theme.primary,
                        foregroundColor: Colors.white,
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                      ),
                      child: _isGenerating
                          ? const SizedBox(width: 24, height: 24, child: CircularProgressIndicator(color: Colors.white, strokeWidth: 2))
                          : const Text('Generate Codes', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                    ),
                  ),
                ],
              ),
            ),
            
            const SizedBox(height: 24),
            
            // Results Area
            if (_generatedCodes.isNotEmpty) ...[
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    'Generated Codes (${_generatedCodes.length})',
                    style: TextStyle(color: theme.textPrimary, fontWeight: FontWeight.bold),
                  ),
                  TextButton.icon(
                    onPressed: _copyAllToClipboard,
                    icon: const Icon(Icons.copy, size: 16),
                    label: const Text('Copy All'),
                    style: TextButton.styleFrom(foregroundColor: theme.primary),
                  )
                ],
              ),
              const SizedBox(height: 8),
              Expanded(
                child: Container(
                  decoration: BoxDecoration(
                    color: theme.surfaceElevated.withValues(alpha: 0.5),
                    borderRadius: BorderRadius.circular(12),
                    border: Border.all(color: theme.border),
                  ),
                  child: ListView.separated(
                    padding: const EdgeInsets.all(12),
                    itemCount: _generatedCodes.length,
                    separatorBuilder: (_, __) => const Divider(height: 1),
                    itemBuilder: (context, index) {
                      return ListTile(
                        dense: true,
                        contentPadding: const EdgeInsets.symmetric(horizontal: 8),
                        leading: CircleAvatar(
                          radius: 12,
                          backgroundColor: theme.primary.withValues(alpha: 0.2),
                          child: Text('${index + 1}', style: TextStyle(fontSize: 10, color: theme.primary, fontWeight: FontWeight.bold)),
                        ),
                        title: Text(
                          _generatedCodes[index],
                          style: TextStyle(
                            fontFamily: 'monospace',
                            color: theme.textPrimary,
                            fontWeight: FontWeight.w600,
                            letterSpacing: 1.2,
                          ),
                        ),
                        trailing: IconButton(
                          icon: const Icon(Icons.copy, size: 18),
                          color: theme.textSecondary,
                          onPressed: () {
                            Clipboard.setData(ClipboardData(text: _generatedCodes[index]));
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('Copied!'), duration: Duration(seconds: 1)),
                            );
                          },
                        ),
                      );
                    },
                  ),
                ),
              ),
            ] else if (!_isGenerating) ...[
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Icon(Icons.code_off, size: 64, color: theme.border),
                      const SizedBox(height: 16),
                      Text('No codes generated yet.', style: TextStyle(color: theme.textSecondary)),
                    ],
                  ),
                ),
              )
            ],
          ],
        ),
      ),
    );
  }
}
