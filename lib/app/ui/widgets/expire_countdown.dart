import 'dart:async';
import 'package:flutter/material.dart';

/// ExpireCountdown
/// - รับค่า `expiredAt` แล้วคำนวณเวลาที่เหลือจาก `DateTime.now()`
/// - อัปเดตทุก 1 วินาที
/// - แสดงสถานะหมดอายุเมื่อเวลาหมด
///
/// ตัวอย่าง:
/// ExpireCountdown(
///   expiredAt: DateTime.parse('2026-01-11T21:30:00+07:00'),
/// )
class ExpireCountdown extends StatefulWidget {
  final DateTime expiredAt;

  /// เรียกเมื่อเวลาหมด (ยิงครั้งเดียว)
  final VoidCallback? onExpired;

  /// รูปแบบข้อความที่แสดงตอนเหลือเวลา
  /// default: 'Expires in 01:23:45'
  final String Function(Duration remaining)? labelBuilder;

  /// รูปแบบข้อความที่แสดงตอนหมดอายุ
  /// default: 'Expired'
  final String expiredText;

  /// ปรับสีตามสถานะ (ใกล้หมด/หมดแล้ว)
  final TextStyle? normalStyle;
  final TextStyle? warningStyle;
  final TextStyle? expiredStyle;

  /// เกณฑ์ “ใกล้หมดอายุ” (default 5 นาที)
  final Duration warningThreshold;

  /// จะให้แสดงวินาทีหรือไม่ (default true)
  final bool showSeconds;

  const ExpireCountdown({
    super.key,
    required this.expiredAt,
    this.onExpired,
    this.labelBuilder,
    this.expiredText = 'Expired',
    this.normalStyle,
    this.warningStyle,
    this.expiredStyle,
    this.warningThreshold = const Duration(minutes: 1),
    this.showSeconds = true,
  });

  @override
  State<ExpireCountdown> createState() => _ExpireCountdownState();
}

class _ExpireCountdownState extends State<ExpireCountdown> {
  Timer? _timer;
  bool _hasFiredExpired = false;

  Duration get _remaining {
    final now = DateTime.now();
    final diff = widget.expiredAt.difference(now);
    return diff.isNegative ? Duration.zero : diff;
  }

  @override
  void initState() {
    super.initState();
    _startTimer();
  }

  @override
  void didUpdateWidget(covariant ExpireCountdown oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.expiredAt != widget.expiredAt) {
      _hasFiredExpired = false;
      _restartTimer();
    }
  }

  void _restartTimer() {
    _timer?.cancel();
    _timer = null;
    setState(() {});
    _startTimer();
  }

  void _startTimer() {
    // ถ้าหมดแล้ว ไม่ต้องตั้ง timer
    if (_remaining == Duration.zero) {
      _fireExpiredIfNeeded();
      return;
    }

    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      if (!mounted) return;

      final r = _remaining;
      if (r == Duration.zero) {
        _timer?.cancel();
        _timer = null;
        _fireExpiredIfNeeded();
      }
      setState(() {});
    });
  }

  void _fireExpiredIfNeeded() {
    if (_hasFiredExpired) return;
    _hasFiredExpired = true;
    widget.onExpired?.call();
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _two(int n) => n.toString().padLeft(2, '0');

  String _format(Duration d) {
    final totalSeconds = d.inSeconds;
    final hours = totalSeconds ~/ 3600;
    final minutes = (totalSeconds % 3600) ~/ 60;
    final seconds = totalSeconds % 60;

    if (!widget.showSeconds) {
      // ปัดขึ้นนาทีเพื่อไม่ให้ผู้ใช้เห็นว่ามัน “กระตุก”
      final totalMinutes = (totalSeconds / 60).ceil();
      final h = totalMinutes ~/ 60;
      final m = totalMinutes % 60;
      return '${_two(h)}:${_two(m)}';
    }

    if (hours == 0) {
      return '${_two(minutes)}:${_two(seconds)}';
    }

    return '${_two(hours)}:${_two(minutes)}:${_two(seconds)}';
  }

  @override
  Widget build(BuildContext context) {
    final remaining = _remaining;
    final isExpired = remaining == Duration.zero;
    final isWarning = !isExpired && remaining <= widget.warningThreshold;

    final defaultNormal = Theme.of(context).textTheme.titleLarge;
    final defaultWarning = defaultNormal?.copyWith(color: Colors.orange);
    final defaultExpired = defaultNormal?.copyWith(color: Colors.red);

    if (isExpired) {
      return Text(widget.expiredText,
          style: widget.expiredStyle ?? defaultExpired);
    }

    final style = isWarning
        ? (widget.warningStyle ?? defaultWarning)
        : (widget.normalStyle ?? defaultNormal);

    final text = widget.labelBuilder != null
        ? widget.labelBuilder!(remaining)
        : 'Expires in ${_format(remaining)}';

    return Text(text, style: style);
  }
}
