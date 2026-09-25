import 'package:flutter/material.dart';

class CalibrationScreen extends StatelessWidget {
  const CalibrationScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: ListView(
        padding: const EdgeInsets.fromLTRB(20, 24, 20, 20),
        children: [
          Text('Kalibrasyon', style: Theme.of(context).textTheme.headlineMedium?.copyWith(fontWeight: FontWeight.w800)),
          const SizedBox(height: 8),
          const Text('Rahat duyduğunuz hedef seviyeyi belirleyin.', style: TextStyle(fontSize: 17, color: Colors.black54)),
          const SizedBox(height: 28),
          Card(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const Icon(Icons.hearing, size: 64, color: Color(0xFF087F8C)),
                  const SizedBox(height: 16),
                  const Text('Kalibrasyon sihirbazı', style: TextStyle(fontSize: 22, fontWeight: FontWeight.w800)),
                  const SizedBox(height: 10),
                  const Text('Bu özellik Faz 1 arayüzünde hazırlanmıştır. Gerçek ses üretimi ve kayıtlı hedef seviye bir sonraki fazda eklenecek.', textAlign: TextAlign.center, style: TextStyle(fontSize: 16, height: 1.4, color: Colors.black54)),
                  const SizedBox(height: 22),
                  SizedBox(width: double.infinity, height: 54, child: FilledButton(onPressed: null, child: Text('KALİBRASYONU BAŞLAT', style: TextStyle(fontSize: 16, fontWeight: FontWeight.w700)))),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          const Text('Not: Bu uygulama tıbbi işitme testi değildir.', textAlign: TextAlign.center, style: TextStyle(color: Colors.black54)),
        ],
      ),
    );
  }
}