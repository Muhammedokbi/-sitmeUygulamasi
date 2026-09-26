import 'package:flutter/material.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  bool _previewEnabled = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        children: [
          Text('HearAssist', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 6),
          Text(
            'Daha rahat duymak için kişisel ses desteği',
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 24),
          _MicrophoneStatus(isPreviewEnabled: _previewEnabled),
          const SizedBox(height: 16),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Ses seviyesi', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 12),
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.end,
                    children: [
                      Text(
                        _previewEnabled ? '58' : '—',
                        style: theme.textTheme.displayMedium?.copyWith(
                          color: theme.colorScheme.primary,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      const Padding(
                        padding: EdgeInsets.only(left: 8, bottom: 9),
                        child: Text('dB', style: TextStyle(fontSize: 20)),
                      ),
                    ],
                  ),
                  const SizedBox(height: 12),
                  ClipRRect(
                    borderRadius: BorderRadius.circular(8),
                    child: LinearProgressIndicator(
                      minHeight: 18,
                      value: _previewEnabled ? .58 : 0,
                      backgroundColor: const Color(0xFFE0E8EA),
                    ),
                  ),
                  const SizedBox(height: 20),
                  _MetricRow(
                    label: 'Ortam gürültüsü',
                    value: _previewEnabled ? '42 dB' : '—',
                  ),
                  const SizedBox(height: 12),
                  _MetricRow(
                    label: 'Ses desteği',
                    value: _previewEnabled ? '+12 dB' : '—',
                  ),
                  const SizedBox(height: 12),
                  const _MetricRow(label: 'Hedef seviye', value: '70 dB'),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          SizedBox(
            height: 68,
            child: FilledButton.icon(
              onPressed: () =>
                  setState(() => _previewEnabled = !_previewEnabled),
              icon: Icon(
                _previewEnabled ? Icons.stop_rounded : Icons.play_arrow_rounded,
                size: 32,
              ),
              label: Text(
                _previewEnabled ? 'DURDUR' : 'BAŞLAT',
                style:
                    const TextStyle(fontSize: 21, fontWeight: FontWeight.w800),
              ),
            ),
          ),
          const SizedBox(height: 14),
          Container(
            padding: const EdgeInsets.all(14),
            decoration: BoxDecoration(
              color: const Color(0xFFFFF4D8),
              borderRadius: BorderRadius.circular(14),
            ),
            child: const Text(
              'Faz 1 arayüz önizlemesidir. Gösterilen örnek değerler mikrofondan ölçülmez; gerçek ses desteği henüz etkin değildir.',
              style: TextStyle(fontSize: 15, height: 1.4),
            ),
          ),
        ],
      ),
    );
  }
}

class _MicrophoneStatus extends StatelessWidget {
  const _MicrophoneStatus({required this.isPreviewEnabled});

  final bool isPreviewEnabled;

  @override
  Widget build(BuildContext context) {
    return Card(
      color: isPreviewEnabled ? const Color(0xFFE4F4F1) : Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 18),
        child: Row(
          children: [
            Icon(
              Icons.mic_none_rounded,
              size: 36,
              color: Theme.of(context).colorScheme.primary,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Mikrofon', style: TextStyle(fontSize: 16)),
                  Text(
                    isPreviewEnabled ? 'ÖRNEK GÖSTERİM' : 'BAĞLI DEĞİL',
                    style: const TextStyle(
                        fontSize: 19, fontWeight: FontWeight.w800),
                  ),
                ],
              ),
            ),
            Icon(
              Icons.circle,
              size: 14,
              color: isPreviewEnabled ? Colors.orange : Colors.grey,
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
        Expanded(
          child: Text(
            label,
            style: const TextStyle(fontSize: 16, color: Colors.black54),
          ),
        ),
        Text(value,
            style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w700)),
      ],
    );
  }
}
