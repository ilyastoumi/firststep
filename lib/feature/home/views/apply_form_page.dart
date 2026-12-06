import 'package:flutter/material.dart';

import '../../../core/app_state.dart';

class ApplyFormPage extends StatefulWidget {
  final Offer offer;
  const ApplyFormPage({super.key, required this.offer});
  @override
  State<ApplyFormPage> createState() => _ApplyFormPageState();
}

class _ApplyFormPageState extends State<ApplyFormPage> {
  final _key = GlobalKey<FormState>();
  final name = TextEditingController();
  final email = TextEditingController();
  final phone = TextEditingController();
  final letter = TextEditingController();
  final cv = TextEditingController();

  String? _req(String? v) => (v == null || v.trim().isEmpty)
      ? t('Champ obligatoire', 'حقل إجباري')
      : null;

  void _submit() {
    if (!_key.currentState!.validate()) return;
    if (!widget.offer.postulable || hasApplied(widget.offer)) return;
    final ref = submitApplication(widget.offer);
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (ctx) => AlertDialog(
        title: Text(t('Candidature envoyée', 'تم إرسال الترشح')),
        content: Text('${t('Référence', 'المرجع')} : $ref'),
        actions: [
          TextButton(
            onPressed: () => Navigator.popUntil(ctx, (r) => r.isFirst),
            child: const Text('OK'),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(t('Postuler', 'تقدم'))),
      body: Form(
        key: _key,
        child: ListView(
          padding: const EdgeInsets.all(16),
          children: [
            Text(
              widget.offer.title,
              style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 16),
            TextFormField(
              controller: name,
              decoration: InputDecoration(
                labelText: '${t('Nom complet', 'الاسم الكامل')} *',
              ),
              validator: _req,
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: email,
              keyboardType: TextInputType.emailAddress,
              decoration: const InputDecoration(labelText: 'Email *'),
              validator: (v) =>
                  RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(v ?? '')
                  ? null
                  : t('Email invalide', 'بريد غير صالح'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: phone,
              keyboardType: TextInputType.phone,
              decoration: InputDecoration(
                labelText: '${t('Telephone', 'الهاتف')} *',
              ),
              validator: (v) => RegExp(r'^\+?\d{9,13}$').hasMatch(v ?? '')
                  ? null
                  : t('Numero invalide', 'رقم غير صالح'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: letter,
              maxLines: 5,
              decoration: InputDecoration(
                labelText: '${t('Lettre de motivation', 'رسالة التحفيز')} *',
              ),
              validator: (v) => (v ?? '').trim().length >= 5
                  ? null
                  : t('Minimum 5 caracteres', '5 حرفا على الأقل'),
            ),
            const SizedBox(height: 14),
            TextFormField(
              controller: cv,
              decoration: InputDecoration(
                labelText: t(
                  'CV (nom du fichier)',
                  'السيرة الذاتية (اسم الملف)',
                ),
                prefixIcon: const Icon(Icons.attach_file),
              ),
            ),
            const SizedBox(height: 24),
            FilledButton(
              onPressed: _submit,
              child: Text(t('Envoyer la candidature', 'إرسال الترشح')),
            ),
          ],
        ),
      ),
    );
  }
}
