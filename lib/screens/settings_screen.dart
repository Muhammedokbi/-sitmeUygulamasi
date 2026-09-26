import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double _targetLevel = 70;
  double _maximumGain = 12;
  double _minimumGain = 0;
  double _sensitivity = 5;
  bool _noiseReduction = true;
  bool _headphoneMode = true;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 24),
        children: [
          Text('Ayarlar', style: theme.textTheme.headlineMedium),
          const SizedBox(height: 8),
          Text(
            'Ses desteği tercihleri',
            style: theme.textTheme.bodyLarge?.copyWith(color: Colors.black54),
          ),
          const SizedBox(height: 22),
          Card(
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 16, 20, 18),
              child: Column(
                children: [
                  _SettingSlider(
                    title: 'Hedef duyma seviyesi',
                    valueText: '${_targetLevel.round()} dB',
                    value: _targetLevel,
                    min: 50,
                    max: 90,
                    divisions: 40,
                    onChanged: (value) => setState(() => _targetLevel = value),
                  ),
                  const Divider(height: 28),
                  _SettingSlider(
                    title: 'Maksimum ses desteği',
                    valueText: '+${_maximumGain.round()} dB',
                    value: _maximumGain,
                    min: 0,
                    max: 24,
                    divisions: 24,
                    onChanged: (value) => setState(() => _maximumGain = value),
                  ),
                  const Divider(height: 28),
                  _SettingSlider(
                    title: 'Minimum ses desteği',
                    valueText: '+${_minimumGain.round()} dB',
                    value: _minimumGain,
                    min: 0,
                    max: 12,
                    divisions: 12,
                    onChanged: (value) => setState(() => _minimumGain = value),
                  ),
                  const Divider(height: 28),
                  _SettingSlider(
                    title: 'Ses hassasiyeti',
                    valueText: '${_sensitivity.round()} / 10',
                    value: _sensitivity,
                    min: 1,
                    max: 10,
                    divisions: 9,
                    onChanged: (value) => setState(() => _sensitivity = value),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: [
                SwitchListTile.adaptive(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  title: const Text('Gürültü azaltma',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                  subtitle: const Text(
                      'Ses işleme özelliği sonraki aşamada eklenecek.'),
                  value: _noiseReduction,
                  onChanged: (value) => setState(() => _noiseReduction = value),
                ),
                const Divider(height: 1, indent: 20, endIndent: 20),
                SwitchListTile.adaptive(
                  contentPadding:
                      const EdgeInsets.symmetric(horizontal: 20, vertical: 6),
                  title: const Text('Kulaklık modu',
                      style:
                          TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
                  subtitle:
                      const Text('Geri beslemeyi azaltmak için önerilir.'),
                  value: _headphoneMode,
                  onChanged: (value) => setState(() => _headphoneMode = value),
                ),
              ],
            ),
          ),
          const SizedBox(height: 18),
          Card(
            child: ListTile(
              minVerticalPadding: 18,
              leading: Icon(Icons.restart_alt_rounded,
                  color: theme.colorScheme.primary, size: 30),
              title: const Text('Kalibrasyon',
                  style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)),
              subtitle:
                  const Text('Kalibrasyon sekmesinden hedef seviyeyi seçin.'),
            ),
          ),
          const SizedBox(height: 16),
          const Text(
            'Ayarlar şu an bu oturum boyunca tutulur. Cihaza kaydetme sonraki aşamada eklenecek.',
            textAlign: TextAlign.center,
            style: TextStyle(fontSize: 14, color: Colors.black54),
          ),
        ],
      ),
    );
  }
}

class _SettingSlider extends StatelessWidget {
  const _SettingSlider({
    required this.title,
    required this.valueText,
    required this.value,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
  });

  final String title;
  final String valueText;
  final double value;
  final double min;
  final double max;
  final int divisions;
  final ValueChanged<double> onChanged;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Expanded(
                child: Text(title,
                    style: const TextStyle(
                        fontSize: 16, fontWeight: FontWeight.w700))),
            Text(valueText,
                style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                    color: Theme.of(context).colorScheme.primary)),
          ],
        ),
        Slider(
          value: value,
          min: min,
          max: max,
          divisions: divisions,
          label: valueText,
          onChanged: onChanged,
        ),
      ],
    );
  }
}
