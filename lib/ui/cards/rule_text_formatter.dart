String formatRuleDescription(String text) {
  final lines = text
      .split('\n')
      .map((line) => line.trim())
      .where((line) => line.isNotEmpty)
      .toList();
  if (lines.isEmpty) return '';

  final buffer = StringBuffer();
  for (var index = 0; index < lines.length; index++) {
    final line = lines[index];
    final lastLine = index == lines.length - 1;
    buffer.write(line);
    if (lastLine) {
      if (!_endsWithSentencePunctuation(line)) buffer.write('.');
    } else if (line.endsWith(',') ||
        line.endsWith(';') ||
        line.endsWith(':') ||
        _endsWithSentencePunctuation(line)) {
      buffer.write(' ');
    } else {
      buffer.write('. ');
    }
  }
  return buffer.toString();
}

bool _endsWithSentencePunctuation(String text) {
  return text.endsWith('.') || text.endsWith('!') || text.endsWith('?');
}
