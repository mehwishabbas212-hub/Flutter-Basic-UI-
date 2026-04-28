import 'dart:math';

import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

import '../theme/app_colors.dart';
import '../widgets/custom_text_field.dart';
import '../widgets/gradient_background.dart';
import '../widgets/primary_button.dart';

class SendScreen extends StatefulWidget {
  const SendScreen({super.key});

  @override
  State<SendScreen> createState() => _SendScreenState();
}

class _SendScreenState extends State<SendScreen>
    with SingleTickerProviderStateMixin {
  final _addressCtrl = TextEditingController();
  final _amountCtrl = TextEditingController();
  String _asset = 'ETH';
  bool _scanning = false;

  late final AnimationController _pulse;

  static const _assets = ['ETH', 'BTC', 'USDC', 'SOL', 'MATIC'];

  @override
  void initState() {
    super.initState();
    _pulse = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1500),
    )..repeat();
  }

  @override
  void dispose() {
    _addressCtrl.dispose();
    _amountCtrl.dispose();
    _pulse.dispose();
    super.dispose();
  }

  Future<void> _nfcTap() async {
    setState(() => _scanning = true);
    await Future.delayed(const Duration(seconds: 2));
    if (!mounted) return;
    setState(() {
      _scanning = false;
      _addressCtrl.text = '0x9Ab2C4Df8E1F0a3B7C5d6E9F0123A4b56C78D9E0';
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('NFC tag detected — address pulled')),
    );
  }

  void _confirm() {
    if (_addressCtrl.text.trim().isEmpty || _amountCtrl.text.trim().isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Fill in address and amount')),
      );
      return;
    }
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        backgroundColor: AppColors.surfaceElevated,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(20),
        ),
        title: Row(
          children: [
            Container(
              width: 44,
              height: 44,
              decoration: BoxDecoration(
                color: AppColors.success.withOpacity(0.18),
                borderRadius: BorderRadius.circular(14),
              ),
              child: const Icon(Icons.check_circle_outline_rounded,
                  color: AppColors.success, size: 24),
            ),
            const SizedBox(width: 12),
            Text(
              'Transaction Sent',
              style: GoogleFonts.inter(
                color: AppColors.textPrimary,
                fontSize: 17,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        content: Text(
          'Sent ${_amountCtrl.text} $_asset to ${_addressCtrl.text.substring(0, 10)}...',
          style: GoogleFonts.inter(
            color: AppColors.textSecondary,
            fontSize: 14,
            height: 1.4,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(ctx);
              Navigator.pop(context);
            },
            child: const Text('Done'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Send Crypto'),
        leading: IconButton(
          icon: const Icon(Icons.arrow_back_ios_new_rounded, size: 18),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      extendBodyBehindAppBar: true,
      body: GradientBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 32),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                _buildAssetSelector(),
                const SizedBox(height: 24),
                _buildAmountField(),
                const SizedBox(height: 22),
                CustomTextField(
                  controller: _addressCtrl,
                  labelText: 'Recipient address',
                  hintText: '0x...',
                  prefixIcon: Icons.account_balance_wallet_outlined,
                  suffix: IconButton(
                    onPressed: () {},
                    icon: const Icon(
                      Icons.qr_code_scanner_rounded,
                      color: AppColors.primary,
                      size: 22,
                    ),
                  ),
                ),
                const SizedBox(height: 22),
                _buildNfcButton(),
                const SizedBox(height: 22),
                _buildFeeRow(),
                const SizedBox(height: 28),
                PrimaryButton(
                  label: 'Confirm & Send',
                  icon: Icons.lock_outline_rounded,
                  onPressed: _confirm,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAssetSelector() {
    return SizedBox(
      height: 44,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _assets.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (_, i) {
          final symbol = _assets[i];
          final selected = _asset == symbol;
          return InkWell(
            borderRadius: BorderRadius.circular(14),
            onTap: () => setState(() => _asset = symbol),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              padding: const EdgeInsets.symmetric(horizontal: 18),
              decoration: BoxDecoration(
                gradient: selected ? AppColors.primaryGradient : null,
                color: selected ? null : AppColors.surface,
                border: Border.all(
                  color: selected ? Colors.transparent : AppColors.border,
                ),
                borderRadius: BorderRadius.circular(14),
              ),
              child: Center(
                child: Text(
                  symbol,
                  style: GoogleFonts.inter(
                    color: selected ? Colors.white : AppColors.textSecondary,
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.4,
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }

  Widget _buildAmountField() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 22),
      decoration: BoxDecoration(
        color: AppColors.surface,
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'You send',
            style: GoogleFonts.inter(
              color: AppColors.textMuted,
              fontSize: 12,
              fontWeight: FontWeight.w500,
              letterSpacing: 0.4,
            ),
          ),
          const SizedBox(height: 8),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Expanded(
                child: TextField(
                  controller: _amountCtrl,
                  keyboardType: const TextInputType.numberWithOptions(
                      decimal: true),
                  style: GoogleFonts.inter(
                    color: AppColors.textPrimary,
                    fontSize: 30,
                    fontWeight: FontWeight.w700,
                  ),
                  decoration: InputDecoration(
                    border: InputBorder.none,
                    enabledBorder: InputBorder.none,
                    focusedBorder: InputBorder.none,
                    isCollapsed: true,
                    hintText: '0.00',
                    hintStyle: GoogleFonts.inter(
                      color: AppColors.textMuted,
                      fontSize: 30,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
              Container(
                padding:
                    const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: AppColors.surfaceElevated,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text(
                      _asset,
                      style: GoogleFonts.inter(
                        color: AppColors.textPrimary,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const SizedBox(width: 4),
                    const Icon(Icons.expand_more_rounded,
                        color: AppColors.textMuted, size: 18),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 6),
          Text(
            '≈ \$${_estimatedFiat()}',
            style: GoogleFonts.inter(
              color: AppColors.textSecondary,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  String _estimatedFiat() {
    final amt = double.tryParse(_amountCtrl.text) ?? 0;
    final price = {
      'ETH': 3155.0,
      'BTC': 64020.0,
      'USDC': 1.0,
      'SOL': 150.0,
      'MATIC': 0.78,
    }[_asset]!;
    return (amt * price).toStringAsFixed(2);
  }

  Widget _buildNfcButton() {
    return InkWell(
      onTap: _scanning ? null : _nfcTap,
      borderRadius: BorderRadius.circular(20),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 18),
        decoration: BoxDecoration(
          color: AppColors.surface,
          border: Border.all(
            color: _scanning ? AppColors.primary : AppColors.border,
            width: _scanning ? 1.5 : 1,
          ),
          borderRadius: BorderRadius.circular(20),
        ),
        child: Row(
          children: [
            AnimatedBuilder(
              animation: _pulse,
              builder: (_, __) {
                return Container(
                  width: 56,
                  height: 56,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary
                        .withOpacity(_scanning ? 0.2 : 0.14),
                    boxShadow: _scanning
                        ? [
                            BoxShadow(
                              color: AppColors.primary.withOpacity(
                                0.5 *
                                    (1 - (_pulse.value - 0.5).abs() * 2)
                                        .clamp(0, 1),
                              ),
                              blurRadius: 20 + 10 * sin(_pulse.value * pi),
                              spreadRadius: 4 * sin(_pulse.value * pi),
                            ),
                          ]
                        : null,
                  ),
                  child: const Icon(
                    Icons.nfc_rounded,
                    color: AppColors.primary,
                    size: 28,
                  ),
                );
              },
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _scanning ? 'Scanning...' : 'Tap to Send via NFC',
                    style: GoogleFonts.inter(
                      color: AppColors.textPrimary,
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    _scanning
                        ? 'Hold your device near the NFC tag'
                        : 'Hold devices together to autofill recipient',
                    style: GoogleFonts.inter(
                      color: AppColors.textMuted,
                      fontSize: 12.5,
                      height: 1.4,
                    ),
                  ),
                ],
              ),
            ),
            Icon(
              _scanning
                  ? Icons.sensors_rounded
                  : Icons.arrow_forward_ios_rounded,
              color: AppColors.textMuted,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildFeeRow() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        color: AppColors.surface.withOpacity(0.5),
        border: Border.all(color: AppColors.border),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Column(
        children: [
          _feeRow('Network', 'Ethereum'),
          const SizedBox(height: 10),
          _feeRow('Estimated fee', '\$2.41'),
          const SizedBox(height: 10),
          _feeRow('Arrival', '~ 30 seconds'),
        ],
      ),
    );
  }

  Widget _feeRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: GoogleFonts.inter(
            color: AppColors.textMuted,
            fontSize: 13,
          ),
        ),
        Text(
          value,
          style: GoogleFonts.inter(
            color: AppColors.textPrimary,
            fontSize: 13,
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}
