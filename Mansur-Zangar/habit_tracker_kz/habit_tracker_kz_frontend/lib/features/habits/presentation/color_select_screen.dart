import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

class ColorSelectScreen extends ConsumerWidget {
  final String id;
  const ColorSelectScreen({super.key, required this.id});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final code = Localizations.localeOf(context).languageCode;
    String tr(String s) {
      if (code == 'ru') return s == 'Select Color' ? 'Выберите цвет' : s;
      if (code == 'kk') return s == 'Select Color' ? 'Түсті таңдаңыз' : s;
      return s;
    }

    final colors = <Color>[
      const Color(0xffd87c29),
      const Color(0xff2e6bf0),
      const Color(0xff7a7d84),
      const Color(0xff1dd1a1),
      const Color(0xff27ae60),
      const Color(0xffe74c3c),
      const Color(0xffff6b6b),
      const Color(0xff55efc4),
      const Color(0xff6c5ce7),
      const Color(0xfff39c12),
      const Color(0xff0984e3),
      const Color(0xffd63031),
      const Color(0xff00b894),
      const Color(0xffe17055),
      const Color(0xff16a085),
      const Color(0xff2d3436),
      const Color(0xff74b9ff),
      const Color(0xffa29bfe),
      const Color(0xff81ecec),
      const Color(0xfffd79a8),
      const Color(0xff00cec9),
      const Color(0xffffa502),
      const Color(0xff636e72),
      const Color(0xffe84393),
    ];

    return Scaffold(
      appBar: AppBar(
        leading: IconButton(onPressed: () => context.pop(), icon: const Icon(Icons.arrow_back_rounded)),
        title: Text(tr('Select Color')),
        centerTitle: true,
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(16),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 5,
          mainAxisSpacing: 16,
          crossAxisSpacing: 16,
        ),
        itemCount: colors.length,
        itemBuilder: (context, i) => InkWell(
          customBorder: const CircleBorder(),
          onTap: () => context.pop<int>(colors[i].toARGB32()),
          child: CircleAvatar(backgroundColor: colors[i], radius: 28),
        ),
      ),
    );
  }
}
