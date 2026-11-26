/// Oxford Word Skills Elementary (2nd edition): Units 1-50.
/// Titles, module names and page numbers were read from the contents pages of
/// the uploaded PDF. Vocabulary/exercises per unit are added in later batches.
class OxfordUnit {
  final int number;
  final String title;
  final int page;
  final String module;
  const OxfordUnit(this.number, this.title, this.page, this.module);
}

const _le = 'Learning English';
const _nt = 'Numbers and time';
const _pe = 'People';
const _p1 = 'Language section 1: prepositions';
const _el = 'Everyday life';
const _wo = 'The world around us';
const _p2 = 'Language section 2: verbs';
const _fd = 'Food and drink';

const List<OxfordUnit> oxfordUnits = [
  OxfordUnit(1, 'Classroom vocabulary', 12, _le),
  OxfordUnit(2, 'Grammar words', 13, _le),
  OxfordUnit(3, 'Using this book', 14, _le),
  OxfordUnit(4, 'Learning new words', 16, _le),
  OxfordUnit(5, 'Classroom activities', 18, _le),
  OxfordUnit(6, 'Numbers', 20, _nt),
  OxfordUnit(7, 'Telling the time', 22, _nt),
  OxfordUnit(8, 'Days, seasons and dates', 24, _nt),
  OxfordUnit(9, 'Time words and phrases', 26, _nt),
  OxfordUnit(10, 'Parts of the body', 28, _pe),
  OxfordUnit(11, 'Describing people', 30, _pe),
  OxfordUnit(12, 'Physical actions', 32, _pe),
  OxfordUnit(13, 'Personal information', 34, _pe),
  OxfordUnit(14, 'Family', 36, _pe),
  OxfordUnit(15, 'Personality', 38, _pe),
  OxfordUnit(16, 'Relationships', 40, _pe),
  OxfordUnit(17, 'Feelings', 42, _pe),
  OxfordUnit(18, 'Prepositions: time', 44, _p1),
  OxfordUnit(19, 'Prepositions: direction', 45, _p1),
  OxfordUnit(20, 'Prepositions: place', 46, _p1),
  OxfordUnit(21, 'Prepositions: phrases', 48, _p1),
  OxfordUnit(22, 'Word + preposition', 50, _p1),
  OxfordUnit(23, 'Routines', 52, _el),
  OxfordUnit(24, 'Clothes', 54, _el),
  OxfordUnit(25, 'Accessories', 56, _el),
  OxfordUnit(26, 'Colours, size and appearance', 58, _el),
  OxfordUnit(27, 'Money', 60, _el),
  OxfordUnit(28, 'Shopping', 62, _el),
  OxfordUnit(29, 'Possessions', 64, _el),
  OxfordUnit(30, 'Crime', 66, _el),
  OxfordUnit(31, 'Illness', 68, _el),
  OxfordUnit(32, 'Injuries', 70, _el),
  OxfordUnit(33, 'Geography', 71, _wo),
  OxfordUnit(34, 'The environment', 72, _wo),
  OxfordUnit(35, 'Countries and nationalities', 74, _wo),
  OxfordUnit(36, 'My country', 76, _wo),
  OxfordUnit(37, 'Weather', 78, _wo),
  OxfordUnit(38, 'Animals, insects and birds', 80, _wo),
  OxfordUnit(39, 'Irregular verbs', 82, _p2),
  OxfordUnit(40, 'have got and have', 84, _p2),
  OxfordUnit(41, 'make or do', 86, _p2),
  OxfordUnit(42, 'get', 88, _p2),
  OxfordUnit(43, 'see', 89, _p2),
  OxfordUnit(44, 'Verbs and nouns with the same form', 90, _p2),
  OxfordUnit(45, 'Shopping for food', 92, _fd),
  OxfordUnit(46, 'Fruit and vegetables', 94, _fd),
  OxfordUnit(47, 'Meat and fish', 96, _fd),
  OxfordUnit(48, 'A restaurant table', 97, _fd),
  OxfordUnit(49, 'Eating in a restaurant', 98, _fd),
  OxfordUnit(50, 'In a café', 100, _fd),
];
