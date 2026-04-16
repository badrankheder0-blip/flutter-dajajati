import 'package:dajajati/app/core/services/live_activity_service.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class LiveActivityPage extends StatelessWidget {
  LiveActivityPage({super.key});

  final _service = LiveActivityService();

  void _showResult(BuildContext context, bool success, String action) {
    final message = success
        ? '$action succeeded ✅'
        : '$action failed ❌ (check console logs)';
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: success ? Colors.green : Colors.red,
        duration: const Duration(seconds: 2),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('iOS Live Notification'),
        backgroundColor: Colors.pinkAccent,
      ),
      body: Center(
        child: SingleChildScrollView(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const SizedBox(height: 24),
              CupertinoButton.filled(
                color: Colors.pinkAccent,
                child: const Text('Start Live Activity'),
                onPressed: () async {
                  final success = await _service.startLiveActivity(
                    data: LiveActivityModel(
                      carModel: 'Corolla',
                      driverCode: 'XJUAKF',
                      minutesToArrive: 10,
                      carArriveProgress: 0,
                    ),
                  );
                  if (context.mounted) {
                    _showResult(context, success, 'Start Live Activity');
                  }
                },
              ),
              const SizedBox(height: 24),
              CupertinoButton.filled(
                color: Colors.pinkAccent,
                child: const Text('Update Live Activity- 25%'),
                onPressed: () async {
                  final success = await _service.updateLiveActivity(
                    data: LiveActivityModel(
                      carModel: 'Corolla',
                      driverCode: 'XJUAKF',
                      minutesToArrive: 7,
                      carArriveProgress: 25,
                    ),
                  );
                  if (context.mounted) {
                    _showResult(context, success, 'Update 25%');
                  }
                },
              ),
              const SizedBox(height: 24),
              CupertinoButton.filled(
                color: Colors.pinkAccent,
                child: const Text('Update Live Activity - 50%'),
                onPressed: () async {
                  final success = await _service.updateLiveActivity(
                    data: LiveActivityModel(
                      carModel: 'Corolla',
                      driverCode: 'XJUAKF',
                      minutesToArrive: 5,
                      carArriveProgress: 50,
                    ),
                  );
                  if (context.mounted) {
                    _showResult(context, success, 'Update 50%');
                  }
                },
              ),
              const SizedBox(height: 24),
              CupertinoButton.filled(
                color: Colors.pinkAccent,
                child: const Text('Update Live Activity - 75%'),
                onPressed: () async {
                  final success = await _service.updateLiveActivity(
                    data: LiveActivityModel(
                      carModel: 'Corolla',
                      driverCode: 'XJUAKF',
                      minutesToArrive: 2,
                      carArriveProgress: 75,
                    ),
                  );
                  if (context.mounted) {
                    _showResult(context, success, 'Update 75%');
                  }
                },
              ),
              const SizedBox(height: 24),
              CupertinoButton.filled(
                color: Colors.pinkAccent,
                child: const Text('Update Live Activity - 100%'),
                onPressed: () async {
                  final success = await _service.updateLiveActivity(
                    data: LiveActivityModel(
                      carModel: 'Corolla',
                      driverCode: 'XJUAKF',
                      minutesToArrive: 0,
                      carArriveProgress: 100,
                    ),
                  );
                  if (context.mounted) {
                    _showResult(context, success, 'Update 100%');
                  }
                },
              ),
              const SizedBox(height: 24),
              CupertinoButton.filled(
                color: Colors.pinkAccent,
                child: const Text('End Live Activity'),
                onPressed: () async {
                  final success = await _service.endLiveActivity();
                  if (context.mounted) {
                    _showResult(context, success, 'End Live Activity');
                  }
                },
              ),
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}
