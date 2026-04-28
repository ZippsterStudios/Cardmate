String cardSummary(String name) {
  return switch (name) {
    'Ruthless Freedom' => 'Friendly pieces can be captured.',
    'Bloodlust' => 'Captures must be taken.',
    'Pacifist' => 'Captures are forbidden.',
    'Equal Trade' => 'Only equal-value captures.',
    'Cold-Blooded Killer' => 'Capture to move again.',
    'Calculated Sacrifice' => 'Self-capture to move again.',
    _ => name.contains('Only') || name.startsWith('No')
        ? 'Movement is restricted.'
        : 'Standard movement.',
  };
}
