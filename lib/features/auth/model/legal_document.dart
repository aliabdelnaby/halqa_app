/// الوثائق القانونية الأربع التي يطّلع عليها الطالب قبل الموافقة.
/// نصوصها في ملفات الترجمة (مسودة قابلة للتعديل دون لمس الكود).
enum LegalDocument {
  terms,
  privacy,
  safety,
  sessions;

  /// رقم نسخة المسودة الظاهر في رأس كل وثيقة.
  static const String version = 'V1.0';
}

/// جزء واحد من نص مادة قانونية بعد تحليله.
sealed class LegalBlock {
  const LegalBlock(this.text);

  final String text;

  /// يحلّل نص المادة سطراً سطراً بصيغة بسيطة:
  /// «- » بند، و«- **مصطلح:** شرح» بند بمصطلح عريض، و«## » عنوان فرعي،
  /// و«> » ملاحظة باهتة، وغير ذلك فقرة.
  static List<LegalBlock> parse(String body) => [
    for (final line in body.split('\n'))
      if (line.trim().isNotEmpty) _parseLine(line.trim()),
  ];

  static LegalBlock _parseLine(String line) {
    if (line.startsWith('## ')) return LegalHeading(line.substring(3));
    if (line.startsWith('> ')) return LegalNote(line.substring(2));
    if (!line.startsWith('- ')) return LegalParagraph(line);
    final item = line.substring(2);
    if (item.startsWith('**')) {
      final end = item.indexOf('**', 2);
      if (end > 2) {
        return LegalItem(
          item.substring(end + 2).trim(),
          term: item.substring(2, end),
        );
      }
    }
    return LegalItem(item);
  }
}

class LegalParagraph extends LegalBlock {
  const LegalParagraph(super.text);
}

class LegalHeading extends LegalBlock {
  const LegalHeading(super.text);
}

class LegalNote extends LegalBlock {
  const LegalNote(super.text);
}

class LegalItem extends LegalBlock {
  const LegalItem(super.text, {this.term});

  /// المصطلح العريض في بداية البند (في التعريفات).
  final String? term;
}
