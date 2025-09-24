import 'package:newrozlearning/data/kurmanji_lesson.dart';

class StoryLesson {
  final String id;
  final String title;
  final String body;
  final List<VocabEntry> vocab;
  final List<MCQ> exam;
  const StoryLesson({
    required this.id,
    required this.title,
    required this.body,
    required this.vocab,
    required this.exam,
  });
}

const storyLessons = [
  StoryLesson(
    id: 'morning',
    title: 'Sibehê Baran',
    body:
        'Baran bi sibehê radibe, çayê dixwe û bi qeteyê diçe dibistanê. Li wir bi hevalên xwe re xwendin dike.',
    vocab: [
      VocabEntry('sibeh', 'Morgen', 'صباح', 'morning', 'matin'),
      VocabEntry('çay', 'Tee', 'شاي', 'tea', 'thé'),
      VocabEntry('heval', 'Freund*in', 'صديق', 'friend', 'ami/e'),
    ],
    exam: [
      MCQ(
        question: 'Baran rojê bi çi dest pê dike?',
        options: [
          'Bi çayê',
          'Bi qehweyê',
          'Bi meyvê',
          'Bi xwarina berê sibehê',
        ],
        correctIndex: 0,
      ),
      MCQ(
        question: 'Baran bi çi re diçe dibistanê?',
        options: ['Bi qeteyê', 'Bi bisîkletê', 'Bi taksiyê', 'Bi pî'],
        correctIndex: 0,
      ),
      MCQ(
        question: 'Li kî re Baran li dibistanê dixwîne?',
        options: [
          'Bi hevalên xwe re',
          'Bi malbatê re',
          'Bi xwe re',
          'Bi mamosteyê re',
        ],
        correctIndex: 0,
      ),
    ],
  ),
  StoryLesson(
    id: 'library_day',
    title: 'Rojek di pirtûkxanê de',
    body:
        'Lîla û Baran li pirtûkxanê dên ku ji bo projeya zanistê lêkolîn bikin. Ew li ser masayekê danişînin, kitêbên zanistî dixwînin û notên xwe têkildar dikin.',
    vocab: [
      VocabEntry(
        'pirtûkxane',
        'Bibliothek',
        'مكتبة',
        'library',
        'bibliothèque',
      ),
      VocabEntry('projeyê', 'Projekt', 'مشروع', 'project', 'projet'),
      VocabEntry('not', 'Notiz', 'ملاحظة', 'note', 'note'),
    ],
    exam: [
      MCQ(
        question: 'Lîla û Baran bo çi di pirtûkxanê de ne?',
        options: [
          'Ji bo projeya zanistê',
          'Ji bo lîstik',
          'Ji bo fotoroman',
          'Ji bo bazirganî',
        ],
        correctIndex: 0,
      ),
      MCQ(
        question: 'Ew li ku danişînin dema ku dixebitin?',
        options: [
          'Li ser masayekê',
          'Li axa derveyî',
          'Li rêzên kitêbê',
          'Li deriyê pirtûkxanê',
        ],
        correctIndex: 0,
      ),
      MCQ(
        question: 'Ew çi tiştên têkildar dikin?',
        options: ['Notên xwe', 'Çayê', 'Fîlman', 'Lîstika komputerê'],
        correctIndex: 0,
      ),
    ],
  ),
  StoryLesson(
    id: 'family_evening',
    title: 'Şevê malbatê',
    body:
        'Di şevê yekşemê de, malbata Rojîn li ser maseyê civî. Dayika wî şîrînî hazir kir, bavê wî dengbêjiyek şîn dipeyivîn û zarok bi hev re lîstin.',
    vocab: [
      VocabEntry('malbat', 'Familie', 'عائلة', 'family', 'famille'),
      VocabEntry('şîrînî', 'Süßigkeit', 'حلوى', 'dessert', 'douceur'),
      VocabEntry(
        'dengbêjî',
        'Volkslied',
        'غناء تراثي',
        'folk song',
        'chant traditionnel',
      ),
    ],
    exam: [
      MCQ(
        question: 'Malbat li çi demê li ser masê civî?',
        options: [
          'Li şevê yekşemê',
          'Li wexta sibehê',
          'Di nîvro de',
          'Li malişo',
        ],
        correctIndex: 0,
      ),
      MCQ(
        question: 'Kî dengbêjiyek dipeyivîn?',
        options: ['Bavê Rojîn', 'Dayika wî', 'Birayê wî', 'Hevalê wî'],
        correctIndex: 0,
      ),
      MCQ(
        question: 'Zarok çi dikin dema ku malbat civî ye?',
        options: [
          'Bi hev re lîstin',
          'Li televîzyonê jê dikin',
          'Derman dixwazin',
          'Li navçe derve diherin',
        ],
        correctIndex: 0,
      ),
    ],
  ),
];
