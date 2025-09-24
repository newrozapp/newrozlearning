import 'package:newrozlearning/data/kurmanji_lesson.dart';

class SubjectVocab {
  final String id;
  final String title;
  final List<VocabEntry> words;
  const SubjectVocab({
    required this.id,
    required this.title,
    required this.words,
  });
}

const subjectsVocab = [
  SubjectVocab(
    id: 'school',
    title: 'Dibistan',
    words: [
      VocabEntry('dibistan', 'Schule', 'مدرسة', 'school', 'école'),
      VocabEntry('mamoste', 'Lehrer*in', 'معلّم/ة', 'teacher', 'enseignant/e'),
      VocabEntry('pirtûk', 'Buch', 'كتاب', 'book', 'livre'),
      VocabEntry(
        'hezarok',
        'Klassenzimmer',
        'صف',
        'classroom',
        'salle de classe',
      ),
      VocabEntry(
        'ferheng',
        'Wörterbuch',
        'قاموس',
        'dictionary',
        'dictionnaire',
      ),
    ],
  ),
  SubjectVocab(
    id: 'travel',
    title: 'Koçerî',
    words: [
      VocabEntry('qetey', 'Bus', 'حافلة', 'bus', 'bus'),
      VocabEntry('balafir', 'Flugzeug', 'طائرة', 'airplane', 'avion'),
      VocabEntry('mêvandar', 'Gast', 'ضيف', 'guest', 'invité'),
      VocabEntry('pasaport', 'Pass', 'جواز السفر', 'passport', 'passeport'),
      VocabEntry('navnîşan', 'Adresse', 'عنوان', 'address', 'adresse'),
    ],
  ),
  SubjectVocab(
    id: 'food',
    title: 'Xwarin',
    words: [
      VocabEntry('nan', 'Brot', 'خبز', 'bread', 'pain'),
      VocabEntry('av', 'Wasser', 'ماء', 'water', 'eau'),
      VocabEntry('frûk', 'Obst', 'فاكهة', 'fruit', 'fruit'),
      VocabEntry('şîr', 'Milch', 'حليب', 'milk', 'lait'),
      VocabEntry('xweşik', 'Lecker', 'لذيذ', 'delicious', 'délicieux'),
    ],
  ),
  SubjectVocab(
    id: 'family',
    title: 'Malbat',
    words: [
      VocabEntry('dayik', 'Mutter', 'أم', 'mother', 'mère'),
      VocabEntry('bav', 'Vater', 'أب', 'father', 'père'),
      VocabEntry('biray', 'Bruder', 'أخ', 'brother', 'frère'),
      VocabEntry('xwişk', 'Schwester', 'أخت', 'sister', 'soeur'),
      VocabEntry('mal', 'Haus', 'منزل', 'home', 'maison'),
    ],
  ),
  SubjectVocab(
    id: 'daily',
    title: 'Rojane',
    words: [
      VocabEntry('sibehê', 'Morgen', 'صباح', 'morning', 'matin'),
      VocabEntry('nîvro', 'Mittag', 'ظهر', 'noon', 'midi'),
      VocabEntry('êvar', 'Abend', 'مساء', 'evening', 'soir'),
      VocabEntry('şev', 'Nacht', 'ليل', 'night', 'nuit'),
      VocabEntry('demjimêr', 'Uhrzeit', 'ساعة', 'time', 'heure'),
    ],
  ),
  SubjectVocab(
    id: 'shopping',
    title: 'Bazirganiyê',
    words: [
      VocabEntry('bikrin', 'Kaufen', 'شراء', 'to buy', 'acheter'),
      VocabEntry('firotin', 'Verkauf', 'بيع', 'sale', 'vente'),
      VocabEntry('bihayê', 'Preis', 'ثمن', 'price', 'prix'),
      VocabEntry('qûntax', 'Kasse', 'صندوق الدفع', 'cash desk', 'caisse'),
      VocabEntry('bazirgan', 'Händler*in', 'تاجر', 'merchant', 'commerçant'),
    ],
  ),
];
