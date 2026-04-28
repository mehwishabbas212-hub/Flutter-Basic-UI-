import 'package:flutter/material.dart';

enum TxType { sent, received }

class CryptoTransaction {
  final String title;
  final String address;
  final double amount;
  final String symbol;
  final double fiatValue;
  final DateTime date;
  final TxType type;
  final IconData icon;
  final Color iconColor;

  const CryptoTransaction({
    required this.title,
    required this.address,
    required this.amount,
    required this.symbol,
    required this.fiatValue,
    required this.date,
    required this.type,
    required this.icon,
    required this.iconColor,
  });
}

class DummyData {
  DummyData._();

  static const String walletAddress =
      '0x7A4F9d83C2bE0aB1e4f8CdE12345A6b78C9D0EfA';

  static final List<CryptoTransaction> transactions = [
    CryptoTransaction(
      title: 'Received BTC',
      address: '0x9Ab...3D2f',
      amount: 0.0241,
      symbol: 'BTC',
      fiatValue: 1542.20,
      date: DateTime.now().subtract(const Duration(hours: 2)),
      type: TxType.received,
      icon: Icons.currency_bitcoin,
      iconColor: Color(0xFFF7931A),
    ),
    CryptoTransaction(
      title: 'Sent ETH',
      address: '0x4Cd...8f1A',
      amount: 0.85,
      symbol: 'ETH',
      fiatValue: 2680.50,
      date: DateTime.now().subtract(const Duration(hours: 9)),
      type: TxType.sent,
      icon: Icons.diamond_outlined,
      iconColor: Color(0xFF8A4DFF),
    ),
    CryptoTransaction(
      title: 'Received USDC',
      address: '0x12B...77eC',
      amount: 320.00,
      symbol: 'USDC',
      fiatValue: 320.00,
      date: DateTime.now().subtract(const Duration(days: 1, hours: 4)),
      type: TxType.received,
      icon: Icons.attach_money_rounded,
      iconColor: Color(0xFF2775CA),
    ),
    CryptoTransaction(
      title: 'Sent SOL',
      address: '0xE3F...0a91',
      amount: 12.4,
      symbol: 'SOL',
      fiatValue: 1860.00,
      date: DateTime.now().subtract(const Duration(days: 2)),
      type: TxType.sent,
      icon: Icons.bolt_rounded,
      iconColor: Color(0xFF00E0C6),
    ),
    CryptoTransaction(
      title: 'Received MATIC',
      address: '0xAa5...c4B2',
      amount: 540.0,
      symbol: 'MATIC',
      fiatValue: 421.20,
      date: DateTime.now().subtract(const Duration(days: 3, hours: 6)),
      type: TxType.received,
      icon: Icons.hexagon_outlined,
      iconColor: Color(0xFF8247E5),
    ),
    CryptoTransaction(
      title: 'Sent BTC',
      address: '0x77B...91Df',
      amount: 0.005,
      symbol: 'BTC',
      fiatValue: 320.10,
      date: DateTime.now().subtract(const Duration(days: 5)),
      type: TxType.sent,
      icon: Icons.currency_bitcoin,
      iconColor: Color(0xFFF7931A),
    ),
  ];
}
