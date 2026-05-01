enum BotDifficulty {
  easy(
    label: 'Easy',
    description: 'Fast tactical play',
  ),
  medium(
    label: 'Medium',
    description: 'Looks one reply ahead',
  ),
  hard(
    label: 'Hard',
    description: 'Deeper position search',
  );

  final String label;
  final String description;

  const BotDifficulty({
    required this.label,
    required this.description,
  });
}
