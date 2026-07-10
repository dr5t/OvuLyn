import 'package:flutter/foundation.dart' show kIsWeb, defaultTargetPlatform, TargetPlatform;
import 'package:razorpay_flutter/razorpay_flutter.dart';
import 'package:flutter_dotenv/flutter_dotenv.dart';
import 'dart:developer';
import 'supabase_client.dart';

class RazorpayService {
  static final RazorpayService instance = RazorpayService._internal();
  RazorpayService._internal();

  late Razorpay _razorpay;
  Function(PaymentSuccessResponse)? _onSuccess;
  Function(PaymentFailureResponse)? _onFailure;

  bool get _isUnsupportedPlatform =>
      kIsWeb ||
      defaultTargetPlatform == TargetPlatform.macOS ||
      defaultTargetPlatform == TargetPlatform.windows ||
      defaultTargetPlatform == TargetPlatform.linux;

  void initialize({
    required Function(PaymentSuccessResponse) onSuccess,
    required Function(PaymentFailureResponse) onFailure,
  }) {
    if (_isUnsupportedPlatform) {
      log('Razorpay is not supported natively on this platform.');
      _onSuccess = onSuccess;
      _onFailure = onFailure;
      return;
    }
    _razorpay = Razorpay();
    _onSuccess = onSuccess;
    _onFailure = onFailure;

    _razorpay.on(Razorpay.EVENT_PAYMENT_SUCCESS, _handlePaymentSuccess);
    _razorpay.on(Razorpay.EVENT_PAYMENT_ERROR, _handlePaymentError);
    _razorpay.on(Razorpay.EVENT_EXTERNAL_WALLET, _handleExternalWallet);
  }

  void dispose() {
    if (!_isUnsupportedPlatform) {
      _razorpay.clear();
    }
  }

  void startCheckout({
    required int amountInPaise,
    required String name,
    required String description,
    required String email,
    required String contact,
  }) {
    final keyId = dotenv.env['RAZORPAY_KEY'] ?? 'rzp_test_mock_key';

    if (_isUnsupportedPlatform) {
      // Mock payment success on unsupported platforms for prototype testing
      log('Simulating payment checkout on unsupported platform...');
      Future.delayed(const Duration(seconds: 2), () {
        _onSuccess?.call(PaymentSuccessResponse(
          'pay_mock_123456',
          'order_mock_123456',
          'sig_mock_123456',
          const {},
        ));
      });
      return;
    }

    final options = {
      'key': keyId,
      'amount': amountInPaise, // e.g., 9900 for Rs. 99
      'name': name,
      'description': description,
      'prefill': {
        'contact': contact,
        'email': email,
      },
      'external': {
        'wallets': ['paytm']
      }
    };

    try {
      _razorpay.open(options);
    } catch (e) {
      log('Error opening Razorpay checkout: $e');
    }
  }

  void _handlePaymentSuccess(PaymentSuccessResponse response) {
    log('Razorpay Payment Success: ${response.paymentId}');
    _onSuccess?.call(response);
  }

  void _handlePaymentError(PaymentFailureResponse response) {
    log('Razorpay Payment Error: ${response.message} (Code: ${response.code})');
    _onFailure?.call(response);
  }

  void _handleExternalWallet(ExternalWalletResponse response) {
    log('Razorpay External Wallet: ${response.walletName}');
  }

  /// Upgrades the user's tier in Supabase
  static Future<bool> upgradeUserToPro() async {
    try {
      final client = SupabaseManager.client;
      final userId = client.auth.currentUser?.id;
      if (userId == null) {
        log('Upgrade failed: No logged in user.');
        return false;
      }
      await client.from('users').update({
        'subscription_tier': 'pro',
      }).eq('id', userId);
      
      log('User upgraded to OvuPro+ successfully.');
      return true;
    } catch (e) {
      log('Database upgrade error: $e');
      return false;
    }
  }
}
