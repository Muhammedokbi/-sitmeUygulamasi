import 'dart:async';
import 'dart:math' as math;

import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  Timer? _demoTimer;
  bool _isRunning = false;
  double _speechLevel = 58;
  double _noiseLevel = 42;

  @override
  void dispose() {
    _demoTimer?.cancel();
    super.dispose();
  }

  void _toggleListening() {
    setState(() => _isRunning = !_isRunning);
    if (_isRunning) {
      _demoTimer = Timer.periodic(const Duration(milliseconds: 700), (_) {
        if (!mounted) return;
        setState(() {
          _speechLevel = 54 + math.Random().nextInt(12);
          _noiseLevel = 38 + math.Random().nextInt(9);
        });
      });
    } else {
      _demoTimer?.cancel();
    }
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final support = math.max(0, 70 - _speechLevel).round();

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        children: [
          Text('HearAssist', style: theme.textTheme.headlineMedium?.copyWith(
                fontWeight: FontWeight.w800,
                color: const Color(0xFF15324B),
              )),
          const SizedBox(height: 4),
          Text(
            'Daha rahat duymak için sade ses desteği',
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 24),
          _StatusCard(isRunning: _isRunning),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ses seviyesi', style: theme.textTheme.titleMedium),
                  const SizedBox(height: 14),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text('${_speechLevel.round()}', style: theme.textTheme.displaySmall?.copyWith(
                            fontWeight: FontWeight.w800,
                            color: const Color(0xFF087F8C),
                          )),
                      const Padding(
                        padding: EdgeInsets.only(bottom: 8, left: 6),
                        child: Text('dB', style: TextStyle(fontSize: 20)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      minHeight: 18,
                      value: (_speechLevel / 100).clamp(0, 1),
                      backgroundColor: const Color(0xFFE0E8EA),
                    ),
                  ),
                  const SizedBox(height: 18),
                  _MetricRow(label: 'Ortam gürültüsü', value: '${_noiseLevel.round()} dB'),
                  const SizedBox(height: 10),
                  _MetricRow(label: 'Uygulanan destek', value: '+$support dB'),
                  const SizedBox(height: 10),
                  const _MetricRow(label: 'Hedef duyma seviyesi', value: '70 dB'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 62,
            child: FilledButton.icon(
              onPressed: _toggleListening,
              icon: Icon(_isRunning ? Icons.stop_rounded : Icons.play_arrow_rounded, size: 30),
              label: Text(_isRunning ? 'DURDUR' : 'BAŞLAT', style: const TextStyle(fontSize: 20, fontWeight: FontWeight.w800)),
            ),
          ),
          const SizedBox(height: 12),
          Text(
            _isRunning ? 'Faz 1 demo ölçümü çalışıyor.' : 'Mikrofon başlatılmaya hazır.',
            textAlign: TextAlign.center,
            style: theme.textTheme.bodyMedium?.copyWith(color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class _StatusCard extends StatelessWidget {
  const _StatusCard({required this.isRunning});

  final bool isRunning;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isRunning ? const Color(0xFFE4F4F1) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            Icon(Icons.mic, size: 34, color: isRunning ? const Color(0xFF087F8C) : Colors.black45),
            const SizedBox(width: 14),
            Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Mikrofon', style: TextStyle(fontSize: 16, color: Colors.black54)),
                Text(isRunning ? 'AKTİF' : 'BEKLEMEDE', style: const TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
              ],
            ),
            const Spacer(),
            Container(
              width: 14,
              height: 14,
              decoration: BoxDecoration(shape: BoxShape.circle, color: isRunning ? Colors.green : Colors.orange),
            ),
          ],
        ),
      ),
    );
  }
}

class _MetricRow extends StatelessWidget {
  const _MetricRow({required this.label, required this.value});

  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(child: Text(label, style: const TextStyle(fontSize: 16, color: Colors.black54))),
        Text(value, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
      ],
    );
  }
}