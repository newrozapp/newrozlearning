class ConversationLine {
  final String speaker;
  final String text;
  const ConversationLine(this.speaker, this.text);
}

class VocabEntry {
  final String ku; // Kurdish (Kurmanji)
  final String de; // German
  final String ar; // Arabic
  final String en; // English
  final String fr; // French
  const VocabEntry(this.ku, this.de, this.ar, this.en, this.fr);
}

class MCQ {
  final String question;
  final List<String> options;
  final int correctIndex;
  const MCQ({
    required this.question,
    required this.options,
    required this.correctIndex,
  });
}

// Conversation content
const List<ConversationLine> kurmanjiConversation = [
  ConversationLine('Baran', 'Slaw Lîla, tu dibistanê çawa dibînî?'),
  ConversationLine('Lîla', 'Dibistan baş e, lê hin dersên dijwar in.'),
  ConversationLine('Baran', 'Kîjan ders hez dikî zêde?'),
  ConversationLine('Lîla', 'Ez hez dikim zanist û wêje. Tu çi dersê hez dikî?'),
  ConversationLine(
    'Baran',
    'Ez hez dikim matematîk. Ew bi berfirehî fehm dike.',
  ),
  ConversationLine('Lîla', 'Tu bi çi re dixwazî bixwînî piştî dibistanê?'),
  ConversationLine('Baran', 'Ez dixwazim li zanîngeha Ewrûpayê bixwînim. Tu?'),
  ConversationLine('Lîla', 'Ez dixwazim mamoste bibim.'),
  ConversationLine('Baran', 'Tu her roj bi çawa herî dibistanê?'),
  ConversationLine('Lîla', 'Ez bi bisîkletê dibim. Tu?'),
  ConversationLine('Baran', 'Ez bi xwarê dibim an jî bi rêya qeteyê.'),
];

// Vocabulary table
const List<VocabEntry> kurmanjiVocabulary = [
  VocabEntry('dibistan', 'Schule', 'مدرسة', 'school', 'école'),
  VocabEntry('ders', 'Fach / Unterricht', 'مادة', 'subject', 'matière'),
  VocabEntry('zanist', 'Wissenschaft', 'علوم', 'science', 'science'),
  VocabEntry('wêje', 'Literatur', 'أدب', 'literature', 'littérature'),
  VocabEntry(
    'matematîk',
    'Mathematik',
    'رياضيات',
    'mathematics',
    'mathématiques',
  ),
  VocabEntry(
    'mamoste',
    'Lehrer*in',
    'معلم / معلمة',
    'teacher',
    'enseignant / enseignante',
  ),
  VocabEntry('zanîngeh', 'Universität', 'جامعة', 'university', 'université'),
  VocabEntry('bisîklet', 'Fahrrad', 'دراجة', 'bicycle', 'vélo'),
  VocabEntry('qetey', 'Bus', 'حافلة', 'bus', 'bus'),
  VocabEntry('xwarê', 'zu Fuß', 'مشيًا', 'on foot', 'à pied'),
];

// A small curated set of multiple-choice questions using the vocabulary and conversation
const List<MCQ> kurmanjiExam = [
  MCQ(
    question: '«dibistan» çi wate dike?',
    options: [
      'Cihê ku zarok dixwînin',
      'Cihê ku xwarin tên firotin',
      'Cihê ku av dişewitîn',
      'Cihê ku mûzîk tên lîstin',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Kî matematîk pir hez dike?',
    options: ['Baran', 'Lîla', 'Mamoste', 'Hevalên wan'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Lîla dixwaze piştî dibistanê çi bibe?',
    options: ['Mamoste', 'Nivîskar', 'Dengbêj', 'Şopdar'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Baran dixwaze li ku bixwîne dema ku dibistan qedî bibe?',
    options: [
      'Li zanîngeha Ewrûpayê',
      'Li bajarê xwe',
      'Li navenda firotanê',
      'Li malê',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Lîla bi çi re gelek car diçe dibistanê?',
    options: ['Bi bisîkletê', 'Bi otobûsê', 'Bi balafirê', 'Bi şemîlê'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Baran bi çi rê diçe dibistanê dema ku naxwaze bisîkletê bîne?',
    options: ['Bi taksiyê', 'Bi xwarê an jî bi qeteyê', 'Bi sefîne', 'Bi otêl'],
    correctIndex: 1,
  ),
  MCQ(
    question: 'Wateya «mamoste» çi ye?',
    options: ['Mirovek ku fêr dike', 'Xwendekar', 'Heval', 'Xizmetkar'],
    correctIndex: 0,
  ),
  MCQ(
    question: '«zanîngeh» çi wate dike?',
    options: ['Zaningeha mezin', 'Qonaqgeh', 'Çiyayê bilind', 'Deriyê bajarê'],
    correctIndex: 0,
  ),
  MCQ(
    question: '«qetey» di kurdî de çi ye?',
    options: ['Otobûs', 'Firoke', 'Bisîklet', 'Gem'],
    correctIndex: 0,
  ),
  MCQ(
    question: '«xwarê» di gotinê de çi tê gotin?',
    options: ['Bi pî', 'Bi deryayê', 'Bi rêwîçê', 'Bi helikopter'],
    correctIndex: 0,
  ),
];

const List<ConversationLine> marketConversation = [
  ConversationLine('Aso', 'Slaw Rojîn, tu li bazarê çi digerî?'),
  ConversationLine('Rojîn', 'Ez dixwazim hinarên tazê û nan bikirim.'),
  ConversationLine('Aso', 'Hinar li ser meza navîn pir xweş in.'),
  ConversationLine('Rojîn', 'Ma dikarî çend kilo ji bo min çêrbikî?'),
  ConversationLine('Aso', 'Erê, em dikarin du kilo li ser vê bihêlin.'),
  ConversationLine('Rojîn', 'Gelek spas. Qîmeta penîrê çiqas e?'),
  ConversationLine(
    'Aso',
    'Yek kilo penîr 12 lîre ye, lê ji bo te ez dikim 10 lîre.',
  ),
  ConversationLine(
    'Rojîn',
    'Ez dixwazim ji bo xwarina şevê jî xiyar û firengî bibim.',
  ),
  ConversationLine('Aso', 'Ezê wan jî bar bikim û bi qutiê pack bikim.'),
  ConversationLine(
    'Rojîn',
    'Tu dikarî listeyekê bo min binivîsî da tunejî tişt bikevmî?',
  ),
  ConversationLine('Aso', 'Belê, ev in: hinar, penîr, xiyar, firengî û nan.'),
  ConversationLine('Rojîn', 'Ev hemû tenê bi 25 lîre ye?'),
  ConversationLine(
    'Aso',
    'Erê, û ezê te caxê şêrinê jî bidim da tu bi hevalan parve bikî.',
  ),
  ConversationLine('Rojîn', 'Zor spas Aso, tu her dem alîkarî dikî.'),
];

const List<VocabEntry> marketVocabulary = [
  VocabEntry('bazar', 'Markt', 'سوق', 'market', 'marché'),
  VocabEntry('hinar', 'Granatapfel', 'رمان', 'pomegranate', 'grenade'),
  VocabEntry('nan', 'Brot', 'خبز', 'bread', 'pain'),
  VocabEntry('penîr', 'Käse', 'جبن', 'cheese', 'fromage'),
  VocabEntry('biha', 'Preis', 'سعر', 'price', 'prix'),
  VocabEntry('liste', 'Liste', 'قائمة', 'list', 'liste'),
  VocabEntry('xiyar', 'Gurke', 'خيار', 'cucumber', 'concombre'),
  VocabEntry('firengî', 'Tomate', 'بندورة', 'tomato', 'tomate'),
  VocabEntry('bar kirin', 'Tragen', 'حمل', 'to carry', 'porter'),
  VocabEntry('caxê şêrin', 'Nachspeise', 'حلوى', 'dessert', 'dessert'),
];

const List<MCQ> marketExam = [
  MCQ(
    question: 'Rojîn di bazarê de kî alîkarî dike?',
    options: ['Aso', 'Baran', 'Lîla', 'Dilovan'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Rojîn çi tiştên sereke dixwaze bikire?',
    options: ['Hinar û nan', 'Kitêb û penûs', 'Kafe û çay', 'Kiras û pantolon'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Qîmeta penîrê ji bo Rojîn heta çiqas hat?',
    options: ['10 lîre', '8 lîre', '12 lîre', '15 lîre'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Bo xwarina şevê çi ji bo Rojîn pêwîst e?',
    options: ['Xiyar û firengî', 'Şîr û av', 'Tûz û peyv', 'Pîvaz û ketçûp'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Aso ji Rojîn re çi xelatek da?',
    options: ['Caxê şêrin', 'Kitêbeke nû', 'Hevî', 'Bilêta konserê'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Listeya Aso çawa qediya?',
    options: [
      'Hinar, penîr, xiyar, firengî û nan',
      'Şev, roj, av û çay',
      'Kitêb, pênûs, defter, çerax',
      'Kiras, pantolon, şet û şapîk',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Tu dikarî bibî min ku Aso tiştan çawa radike?',
    options: [
      'Wan bi qutiê pack dike',
      'Wan li hundurê danişîne',
      'Wan li ser axê danîşte',
      'Wan di xwarinê de hatiye bikaranîn',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Di dawiyê de Rojîn çi got?',
    options: ['Zor spas', 'Tu yî kêfa min', 'Ez naxwim', 'Bê hîçtişt'],
    correctIndex: 0,
  ),
];

const List<ConversationLine> travelConversation = [
  ConversationLine(
    'Dilovan',
    'Slaw Sara, em divê planê koçeriyê ya hefteyê peyda bikin.',
  ),
  ConversationLine(
    'Sara',
    'Erê, ez dixwazim di destpêkê de li Amedê û piştî wê li Wanê bimînin.',
  ),
  ConversationLine(
    'Dilovan',
    'Ez ferman kirim du şev di otêlekê nêzîk çiyayê de.',
  ),
  ConversationLine('Sara', 'Baş e. Ma tu şûna gundan jî têne îcazetê?'),
  ConversationLine(
    'Dilovan',
    'Erê, em ê li gundek xweş navnîşan bikin û avê çavkanî bibînin.',
  ),
  ConversationLine(
    'Sara',
    'Ez dixwazim ji bo hevalan çirokên herêmî tomar bikim.',
  ),
  ConversationLine('Dilovan', 'Ez ê kamera û dengbijên herêmî bidomîne.'),
  ConversationLine('Sara', 'Ma em divê berê ve biletên qeteyê bistînin?'),
  ConversationLine(
    'Dilovan',
    'Belê, ez dîrokên min şande, em ê paşî fermanê bistînin.',
  ),
  ConversationLine('Sara', 'Spas. Tu bîr dikî ku firokev li Cotmehê jî hene?'),
  ConversationLine(
    'Dilovan',
    'Heke em dixwazin herî zû vegerînin, em dikarin bi balafirê vegerînin.',
  ),
  ConversationLine(
    'Sara',
    'Ez hez dikim rêwerzî li hev kirin û dirojê bi hev re nas bikin.',
  ),
  ConversationLine(
    'Dilovan',
    'Ez jî, em ê planek rastî çêbikin û her gav di navbera Kurdistanê de fêr bibin.',
  ),
];

const List<VocabEntry> travelVocabulary = [
  VocabEntry('koçerî', 'Reise', 'رحلة', 'journey', 'voyage'),
  VocabEntry('otêl', 'Hotel', 'فندق', 'hotel', 'hôtel'),
  VocabEntry('qetey', 'Bus', 'حافلة', 'bus', 'bus'),
  VocabEntry('balafir', 'Flugzeug', 'طائرة', 'airplane', 'avion'),
  VocabEntry('gund', 'Dorf', 'قرية', 'village', 'village'),
  VocabEntry('navnîşan', 'Adresse', 'عنوان', 'address', 'adresse'),
  VocabEntry('kamera', 'Kamera', 'كاميرا', 'camera', 'caméra'),
  VocabEntry(
    'dengbêj',
    'Volksänger*in',
    'منشد فلكلور',
    'folk singer',
    'chanteur·euse folk',
  ),
  VocabEntry('plan', 'Plan', 'خطة', 'plan', 'plan'),
  VocabEntry(
    'hevalê rêwîtî',
    'Reisebegleitung',
    'رفيق السفر',
    'travel buddy',
    'compagnon de voyage',
  ),
];

const List<MCQ> travelExam = [
  MCQ(
    question: 'Sara dixwaze li ku dest bi rêwîtîyê bike?',
    options: ['Li Amedê', 'Li Colemêrgê', 'Li Hewlêrê', 'Li Şengalê'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Dilovan çi kir destpêkê da?',
    options: [
      'Fermanê otêlê da',
      'Kitêb kirî',
      'Çay amadekirî',
      'Li malê maye',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Ma gundên nêzîk li planê de ne?',
    options: [
      'Erê, ew dixwazin gundek biserînin',
      'Na, tenê bajar wisa ye',
      'Tenê bazar',
      'Tenê zaninge',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Ji bo çi Sara dixwaze çirok tomar bike?',
    options: [
      'Ji bo hevalan',
      'Ji bo bazirganî',
      'Ji bo dersên zanistî',
      'Ji bo werzîş',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Heke wan hewceyê vegerê zû hebe, çi dikarin bikin?',
    options: [
      'Bi balafirê vegerîn',
      'Li otêlê bimînin',
      'Ber bi navê re veşêrin',
      'Rêwîtî betal bikin',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Kî dixwaze kamera bibe?',
    options: ['Dilovan', 'Sara', 'Rojîn', 'Aso'],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Ma wan hewl da ku biletên qeteyê berê bistînin?',
    options: [
      'Erê, wan dixwazin berê bibistînin',
      'Na, wan naxwazin here',
      'Tenê Sara dixwaze hebin',
      'Aso yan jî Rojîn',
    ],
    correctIndex: 0,
  ),
  MCQ(
    question: 'Armanca dawî ya wan çi ye?',
    options: [
      'Ku di navbera Kurdistanê de fêr bibin',
      'Ku li Ewropayê bixwînin',
      'Ku bazar vekin',
      'Ku çay bişewitin',
    ],
    correctIndex: 0,
  ),
];
