import 'package:dajajati/app/core/services/live_activity_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

/// Test page for iOS Live Activity order tracking.
/// Supports testing multiple simultaneous orders, pickup/delivery toggle,
/// and step-by-step progress updates.
class LiveActivityPage extends StatefulWidget {
  const LiveActivityPage({super.key});

  @override
  State<LiveActivityPage> createState() => _LiveActivityPageState();
}

class _LiveActivityPageState extends State<LiveActivityPage> {
  final _service = LiveActivityService();

  // Test order IDs
  int _currentOrderId = 1001;
  bool _isPickup = false;
  String _lastPushToken = '';

  @override
  void initState() {
    super.initState();

    // Listen for Live Activity taps (deep links)
    _service.onNotificationTap = (orderId) {
      if (mounted) {
        _showResult(context, true, 'Tapped order #$orderId');
      }
    };

    // Listen for push token updates
    _service.onPushTokenUpdate = (orderId, pushToken) {
      setState(() => _lastPushToken = pushToken);
      if (mounted) {
        _showResult(context, true, 'Push token received for order #$orderId');
      }
    };

    // Check if app was launched from Live Activity tap
    _service.getLaunchOrderId().then((orderId) {
      if (orderId != null && mounted) {
        _showResult(context, true, 'Launched from order #$orderId');
      }
    });
  }

  void _showResult(BuildContext context, bool success, String action) {
    final message =
        success ? '$action ✅' : '$action ❌ (check console logs)';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: success ? Colors.green.shade700 : Colors.red.shade700,
        duration: const Duration(seconds: 2),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
      ),
    );
  }

  OrderLiveActivityData _buildData({required int progress}) {
    return OrderLiveActivityData(
      orderId: _currentOrderId,
      title: 'Order #$_currentOrderId',
      title1: 'Dajajati',
      progress: progress,
      isPickup: _isPickup,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Order Live Activity Test'),
        backgroundColor: const Color(0xFFFF6347),
        foregroundColor: Colors.white,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            // ━━━ Order Config Section ━━━
            _buildSectionHeader('Order Configuration'),
            const SizedBox(height: 12),

            // Order ID selector
            Row(
              children: [
                const Text('Order ID:', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 12),
                _buildOrderIdChip(1001),
                const SizedBox(width: 8),
                _buildOrderIdChip(1002),
                const SizedBox(width: 8),
                _buildOrderIdChip(1003),
              ],
            ),
            const SizedBox(height: 12),

            // Pickup / Delivery toggle
            Row(
              children: [
                const Text('Mode:', style: TextStyle(fontSize: 16)),
                const SizedBox(width: 12),
                ChoiceChip(
                  label: const Text('🚗 Delivery'),
                  selected: !_isPickup,
                  onSelected: (_) => setState(() => _isPickup = false),
                  selectedColor: const Color(0xFFFF6347),
                  labelStyle: TextStyle(
                    color: !_isPickup ? Colors.white : Colors.black87,
                  ),
                ),
                const SizedBox(width: 8),
                ChoiceChip(
                  label: const Text('🛍️ Pickup'),
                  selected: _isPickup,
                  onSelected: (_) => setState(() => _isPickup = true),
                  selectedColor: const Color(0xFFFF6347),
                  labelStyle: TextStyle(
                    color: _isPickup ? Colors.white : Colors.black87,
                  ),
                ),
              ],
            ),

            const SizedBox(height: 24),

            // ━━━ Actions Section ━━━
            _buildSectionHeader('Start / End'),
            const SizedBox(height: 12),

            _buildActionButton(
              label: '▶️  Start Live Activity',
              color: const Color(0xFF4CAF50),
              onPressed: () async {
                final success = await _service.startLiveActivity(
                  data: _buildData(progress: 0),
                );
                if (mounted) {
                  _showResult(context, success,
                      'Start order #$_currentOrderId');
                }
              },
            ),
            const SizedBox(height: 10),

            _buildActionButton(
              label: '⏹️  End Live Activity',
              color: const Color(0xFFF44336),
              onPressed: () async {
                final success = await _service.endLiveActivity(
                  orderId: _currentOrderId,
                );
                if (mounted) {
                  _showResult(
                      context, success, 'End order #$_currentOrderId');
                }
              },
            ),

            const SizedBox(height: 24),

            // ━━━ Progress Updates Section ━━━
            _buildSectionHeader('Progress Updates'),
            const SizedBox(height: 12),

            _buildProgressButton(
              label: 'Step 1 — Pending (10%)',
              progress: 10,
              stepDescription: 'order_pending',
            ),
            const SizedBox(height: 8),

            _buildProgressButton(
              label: 'Step 2 — Approved (40%)',
              progress: 40,
              stepDescription: 'order_approved',
            ),
            const SizedBox(height: 8),

            _buildProgressButton(
              label:
                  'Step 3 — ${_isPickup ? "Ready for Pickup" : "Out for Delivery"} (60%)',
              progress: 60,
              stepDescription:
                  _isPickup ? 'ready_to_pickup' : 'out_for_delivery',
            ),
            const SizedBox(height: 8),

            _buildProgressButton(
              label: 'Step 4 — Delivered (100%)',
              progress: 100,
              stepDescription: 'order_delivered',
            ),

            const SizedBox(height: 24),

            // ━━━ Push Token Section ━━━
            if (_lastPushToken.isNotEmpty) ...[
              _buildSectionHeader('Push Token'),
              const SizedBox(height: 8),
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(8),
                  border: Border.all(color: Colors.grey.shade300),
                ),
                child: Text(
                  _lastPushToken,
                  style: const TextStyle(
                    fontSize: 11,
                    fontFamily: 'monospace',
                  ),
                  maxLines: 3,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
            ],

            const SizedBox(height: 24),

            // ━━━ APNs Payload Reference ━━━
            _buildSectionHeader('APNs Payload Example'),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: Colors.grey.shade900,
                borderRadius: BorderRadius.circular(8),
              ),
              child: const Text(
                '{\n'
                '  "aps": {\n'
                '    "content-available": 1\n'
                '  },\n'
                '  "type": "order",\n'
                '  "data": "{\\"id\\": 1001, \\"status\\": \\"approved\\"}"\n'
                '}',
                style: TextStyle(
                  fontSize: 12,
                  fontFamily: 'monospace',
                  color: Colors.greenAccent,
                ),
              ),
            ),
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Text(
      title,
      style: const TextStyle(
        fontSize: 18,
        fontWeight: FontWeight.bold,
        color: Color(0xFF333333),
      ),
    );
  }

  Widget _buildOrderIdChip(int orderId) {
    final isSelected = _currentOrderId == orderId;
    return ChoiceChip(
      label: Text('#$orderId'),
      selected: isSelected,
      onSelected: (_) => setState(() => _currentOrderId = orderId),
      selectedColor: const Color(0xFFFF6347),
      labelStyle: TextStyle(
        color: isSelected ? Colors.white : Colors.black87,
        fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
      ),
    );
  }

  Widget _buildActionButton({
    required String label,
    required Color color,
    required VoidCallback onPressed,
  }) {
    return SizedBox(
      height: 48,
      child: ElevatedButton(
        onPressed: onPressed,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Text(label, style: const TextStyle(fontSize: 15)),
      ),
    );
  }

  Widget _buildProgressButton({
    required String label,
    required int progress,
    required String stepDescription,
  }) {
    final step = _stepFromProgress(progress);
    final isActive = true;

    return SizedBox(
      height: 44,
      child: OutlinedButton(
        onPressed: () async {
          final success = await _service.updateLiveActivity(
            data: _buildData(progress: progress),
          );
          if (mounted) {
            _showResult(context, success,
                'Update order #$_currentOrderId → $progress%');
          }
        },
        style: OutlinedButton.styleFrom(
          foregroundColor: const Color(0xFFFF6347),
          side: const BorderSide(color: Color(0xFFFF6347)),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(10),
          ),
        ),
        child: Row(
          children: [
            // Step indicator dots
            ...List.generate(4, (i) {
              return Container(
                width: 8,
                height: 8,
                margin: const EdgeInsets.only(right: 4),
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: i < step
                      ? const Color(0xFFFF6347)
                      : Colors.grey.shade300,
                ),
              );
            }),
            const SizedBox(width: 8),
            Expanded(
              child: Text(label, style: const TextStyle(fontSize: 13)),
            ),
          ],
        ),
      ),
    );
  }

  int _stepFromProgress(int progress) {
    if (progress <= 25) return 1;
    if (progress <= 50) return 2;
    if (progress <= 75) return 3;
    return 4;
  }
}
