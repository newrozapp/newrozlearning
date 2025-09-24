import 'package:newrozlearning/data/kurmanji_lesson.dart';

class VerbEntry {
  final String ku;
  final String ar;
  final String en;
  const VerbEntry(this.ku, this.ar, this.en);
}

class GrammarTopic {
  final String id;
  final String title;
  final String description;
  final List<String> bullets;
  final List<MCQ> exam;
  final List<VerbEntry>? verbs; // optional, for verbs topic

  const GrammarTopic({
    required this.id,
    required this.title,
    required this.description,
    required this.bullets,
    required this.exam,
    this.verbs,
  });
}

const List<VerbEntry> commonVerbs = [
  VerbEntry('çûn', 'ذهب', 'go'),
  VerbEntry('hatin', 'جاء', 'come'),
  VerbEntry('xwarin', 'أكل', 'eat'),
  VerbEntry('vexwarin', 'شرب', 'drink'),
  VerbEntry('xwendin', 'قرأ/درس', 'read/study'),
  VerbEntry('nivîsandin', 'كتب', 'write'),
  VerbEntry('dîtin', 'رأى', 'see'),
  VerbEntry('gotin', 'قال', 'say'),
  VerbEntry('kirin', 'فعل/عمل', 'do/make'),
  VerbEntry('zanîn', 'علم/عرف', 'know'),
  VerbEntry('fêrbûn', 'تعلّم', 'learn'),
  VerbEntry('xwestin', 'أراد', 'want'),
  VerbEntry('karîn', 'استطاع', 'can/able'),
  VerbEntry('bûn', 'كان/صار', 'be/become'),
];

// Example topics (can be expanded later)
final List<GrammarTopic> grammarPlan = [
  GrammarTopic(
    id: 'pronouns',
    title: 'Zarav (pêşnav)',
    description:
        'Zaravên bingehîn ên kurdî û çawa lêker bi wan re rewend dibe.',
    bullets: [
      'Ez (ez), Tu (tu), Ew (ew), Em (em), Hûn (hûn), Ew (ew).',
      'Lêker bi zaravan re bi pêvekên demê tên girtin.',
      'Negasyon gelek car bi pêvekên ne-/na- tê çêkirin.',
    ],
    exam: const [
      MCQ(
        question: 'Zarava "Ez" ji bo kî ye?',
        options: ['Min', 'Tu', 'Em', 'Ew'],
        correctIndex: 0,
      ),
      MCQ(
        question: 'Zarava "Hûn" kî nîşan dide?',
        options: ['Tu', 'Ew', 'Hûn', 'Em'],
        correctIndex: 2,
      ),
    ],
  ),
  GrammarTopic(
    id: 'verbs',
    title: 'Lêkerên rojane (verb)',
    description: 'Pirsgirêkên rojane û bikaranîna wan.',
    bullets: [
      'Serdema derbas, niha, pêşeroj û ferman jî hene.',
      'Pêvekên hevbeş wek vexwarin (ve + xwarin) gelek têne bikaranîn.',
    ],
    verbs: commonVerbs,
    exam: const [
      MCQ(
        question: 'Wateya "xwendin" çi ye?',
        options: ['Xwarin', 'Xwendin/fêr bûn', 'Nivîsandin', 'Çûn'],
        correctIndex: 1,
      ),
      MCQ(
        question: 'Lêkerê "xwarin" çi nîşan dide?',
        options: ['Xwarin', 'Gotin', 'Hatin', 'Dîtin'],
        correctIndex: 0,
      ),
    ],
  ),
  GrammarTopic(
    id: 'present',
    title: 'Demsa niha',
    description: 'Demsal niha bi pêveka di-/d- derdikeve li pêşê lêkerê.',
    bullets: [
      'Dema niha: di- + kok + -e/-î/-in li gorî zaravê.',
      'Negasyon: na- + lêker.',
    ],
    exam: const [
      MCQ(
        question: 'Negasyon di demsa niha de bi çi tê kirin?',
        options: ['ne-/-na-', 'mi-', 'bi-', 're-'],
        correctIndex: 0,
      ),
    ],
  ),
  GrammarTopic(
    id: 'past',
    title: 'Demsa borî',
    description:
        'Demsal borî bi pêvekên -îm/-î/-in li paşê lêkerê tê damezrandin.',
    bullets: ['Pêveka "hat" dikare peyva demê nêzîkî nîşan bide.'],
    exam: const [
      MCQ(
        question: 'Kengî demsa borî tê bikaranîn?',
        options: ['Demsa niha', 'Demsa borî', 'Demsa pêşeroj', 'Ferman'],
        correctIndex: 1,
      ),
    ],
  ),
  GrammarTopic(
    id: 'future',
    title: 'Demsa pêşeroj',
    description: 'Li bo pêşeroj bi dê an jî pêvekên bi-/ê tê pêşkêşkirin.',
    bullets: ['Rêvekirina dê + lêker têra demê pêşeroj dike.'],
    exam: const [
      MCQ(
        question: 'Kîjan pêvek sermasa pêşerojê nîşan dide?',
        options: ['di', 'dê', 'ne', 'ji'],
        correctIndex: 1,
      ),
    ],
  ),
  GrammarTopic(
    id: 'negation',
    title: 'Negasyon',
    description: 'Negasyon di kurdî de bi ne-/na- pêk tê.',
    bullets: [
      'Di demsa niha de: na- + lêker.',
      'Di çarçoveya dinan de dikare ne- bi lêkerên alîkar re were bikaranîn.',
    ],
    exam: const [
      MCQ(
        question: 'Pêveka negasyonê di demsa niha de çi ye?',
        options: ['di-', 'na-', 'dê', 'ji'],
        correctIndex: 1,
      ),
    ],
  ),
  GrammarTopic(
    id: 'questions',
    title: 'Pirs',
    description: 'Amûrên pirsan wekî Kî, Çi, Kengî, Li ku…',
    bullets: ['Kî (kî), Çi (çi), Kengî (kengî), Li ku (li ku).'],
    exam: const [
      MCQ(
        question: 'Wateya "Kî" çi ye?',
        options: ['Çi', 'Kî', 'Kengî', 'Li ku'],
        correctIndex: 1,
      ),
    ],
  ),
  GrammarTopic(
    id: 'prepositions',
    title: 'Pêvekên cihê',
    description: 'Pêvekên wek ji, li, bi bi mînakên xwe.',
    bullets: ['ji (ji/derve), li (li/ser), bi (bi/biya).'],
    exam: const [
      MCQ(
        question: 'Pêveka "li" zêdetir çi nîşan dide?',
        options: ['Li/ser', 'Ji', 'Bi', 'Ber'],
        correctIndex: 0,
      ),
    ],
  ),
];
