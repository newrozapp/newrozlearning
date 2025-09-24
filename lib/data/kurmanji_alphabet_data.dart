class KurmanjiLetter {
  final String upper;
  final String lower;
  final String word; // example word
  final String sentence; // example sentence
  const KurmanjiLetter(this.upper, this.lower, this.word, this.sentence);
}

// Provided dataset: Letter -> Word -> Sentence
const List<KurmanjiLetter> kurmanjiAlphabet = [
  KurmanjiLetter('A', 'a', 'Av', 'Ezê avê vexwim'),
  KurmanjiLetter('B', 'b', 'Bajar', 'Bajarê me mezin e'),
  KurmanjiLetter('C', 'c', 'cejn', 'Cejna Newrozê pîroz be'),
  KurmanjiLetter('Ç', 'ç', 'Çîrok', 'Ez jî çîrokan hez dikim'),
  KurmanjiLetter('D', 'd', 'Dar', 'Dar li mala me hene'),
  KurmanjiLetter('E', 'e', 'Ezman', 'Ezman îro pir xweş bû'),
  KurmanjiLetter('Ê', 'ê', 'Êvar', 'Êvareke baş bû'),
  KurmanjiLetter('F', 'f', 'Fîravîn', 'Fîravîna me gerîmbû'),
  KurmanjiLetter('G', 'g', 'Govend', 'Ew govendê dike'),
  KurmanjiLetter('H', 'h', 'Hewar', 'Min hewar kir'),
  KurmanjiLetter('I', 'i', 'incas', 'Min incas xwar'),
  KurmanjiLetter('Î', 'î', 'Îro', 'Îro ez çûm dibistanê'),
  KurmanjiLetter('J', 'j', 'Jin', 'Jin jîyan e'),
  KurmanjiLetter('K', 'k', 'Kevok', 'Kevok firi'),
  KurmanjiLetter('L', 'l', 'Lênas', 'Min bi lênas û xwe nivîsî'),
  KurmanjiLetter('M', 'm', 'Mal', 'Me mala xwe firot'),
  KurmanjiLetter('N', 'n', 'Nan', 'Min nan xwar'),
  KurmanjiLetter('O', 'o', 'Osman', 'Navê bavê min Osman e'),
  KurmanjiLetter('P', 'p', 'Pel', 'Pelên darê weşiyan'),
  KurmanjiLetter('Q', 'q', 'Qaz', 'Qaz li mala dapirê min hene'),
  KurmanjiLetter('R', 'r', 'Roj', 'Roja me xweş bû'),
  KurmanjiLetter('S', 's', 'Sêv', 'Min sêv xwar'),
  KurmanjiLetter('Ş', 'ş', 'Şev', 'Şev baş bû'),
  KurmanjiLetter('T', 't', 'Tîp', 'Tîpên kurdî pir xweşin'),
  KurmanjiLetter('U', 'u', 'Gul', 'Gulên zer'),
  KurmanjiLetter('Û', 'û', 'Tû', 'Me tû kirî'),
  KurmanjiLetter('V', 'v', 'Vejîn', 'Vejîn xweşe'),
  KurmanjiLetter('W', 'w', 'Wêne', 'Min wêneya xwe nivîsand'),
  KurmanjiLetter('X', 'x', 'Xwendekar', 'Ez xwendekar im'),
  KurmanjiLetter('Y', 'y', 'Yek', 'Yek şem'),
  KurmanjiLetter('Z', 'z', 'Zîv', 'Zîv pir buhane'),
];
