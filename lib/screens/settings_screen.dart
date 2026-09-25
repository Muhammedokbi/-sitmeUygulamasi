import 'package:flutter/material.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  double _targetLevel = 70;
  bool _headphoneMode = true;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        children: [
          Text('Ayarlar', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 24),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [const Expanded(child: Text('Hedef duyma seviyesi', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700))), Text('${_targetLevel.round()} dB', style: const TextStyle(fontSize: 18, fontWeight: FontWeight.w800, color: Color(0xFF087F8C)))]),
                  Slider(value: _targetLevel, min: 50, max: 90, divisions: 40, label: '${_targetLevel.round()} dB', onChanged: (value) => setState(() => _targetLevel = value)),
                  const Divider(height: 24),
                  SwitchListTile.adaptive(contentPadding: EdgeInsets.zero, title: const Text('Kulaklık modu', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)), subtitle: const Text('Geri beslemeyi azaltmak için önerilir.'), value: _headphoneMode, onChanged: (value) => setState(() => _headphoneMode = value)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: ListTile(leading: const Icon(Icons.restart_alt), title: const Text('Kalibrasyonu tekrar yap', style: TextStyle(fontSize: 17, fontWeight: FontWeight.w700)), subtitle: const Text('Kişisel hedef seviyeyi yeniden belirle'), onTap: () {}),
          ),
        ],
      ),
    );
  }
}