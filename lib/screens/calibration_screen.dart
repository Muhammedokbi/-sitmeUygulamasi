import 'package:flutter/material.dart';

class CalibrationScreen extends StatefulWidget {
  const CalibrationScreen({super.key});

  @override
  State<CalibrationScreen> createState() => _CalibrationScreenState();
}

class _CalibrationScreenState extends State<CalibrationScreen> {
  double _targetLevel = 70;
  bool _saved = false;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        children: [
          Text('Kalibrasyon', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'Kendinizi rahat hissettiğiniz hedef seviyeyi seçin.',
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(22),
              child: Column(
                children: [
                  Icon(Icons.hearing_rounded,
                      size: 68, color: theme.colorScheme.primary),
                  const SizedBox(height: 16),
                  Text('Kişisel tercih', style: theme.textTheme.titleLarge),
                  const SizedBox(height: 10),
                  const Text(
                    'Bu önizlemede ses çalınmaz. Gerçek kalibrasyon adımları ses altyapısıyla birlikte eklenecektir.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                        fontSize: 16, height: 1.45, color: Colors.black54),
                  ),
                  const SizedBox(height: 28),
                  Text(
                    '${_targetLevel.round()} dB',
                    style: theme.textTheme.displaySmall?.copyWith(
                      color: theme.colorScheme.primary,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  Slider(
                    value: _targetLevel,
                    min: 50,
                    max: 90,
                    divisions: 40,
                    label: '${_targetLevel.round()} dB',
                    onChanged: (value) => setState(() {
                      _targetLevel = value;
                      _saved = false;
                    }),
                  ),
                  const SizedBox(height: 12),
                  SizedBox(
                    width: double.infinity,
                    height: 58,
                    child: FilledButton(
                      onPressed: () => setState(() => _saved = true),
                      child: Text(
                        _saved ? 'TERCİH SEÇİLDİ' : 'BU SEVİYEYİ SEÇ',
                        style: const TextStyle(
                            fontSize: 17, fontWeight: FontWeight.w800),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 18),
          const Text(
            'HearAssist tıbbi işitme testi veya işitme cihazı değildir. Seçim bu prototip oturumu için geçerlidir.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 15, color: Colors.black54, height: 1.4),
          ),
        ],
      ),
    );
  }
}
