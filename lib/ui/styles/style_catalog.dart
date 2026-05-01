import 'cardmate_style.dart';
import 'clean/clean_style.dart';
import 'fantasy/fantasy_style.dart';

const cardmateStyles = [fantasyStyle, cleanStyle];

CardmateStyle styleFor(UiStyleId id) {
  return cardmateStyles.firstWhere((style) => style.id == id);
}
