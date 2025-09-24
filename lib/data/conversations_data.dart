import 'package:newrozlearning/data/kurmanji_lesson.dart';

class ConversationLesson {
  final String id;
  final String title;
  final List<ConversationLine> lines;
  final List<VocabEntry> vocab;
  final List<MCQ> exam;
  const ConversationLesson({
    required this.id,
    required this.title,
    required this.lines,
    required this.vocab,
    required this.exam,
  });
}

const conversationLessons = [
  ConversationLesson(
    id: 'school_day',
    title: 'Rojek li dibistanê',
    lines: kurmanjiConversation,
    vocab: kurmanjiVocabulary,
    exam: kurmanjiExam,
  ),
  ConversationLesson(
    id: 'market_trip',
    title: 'Bazara navçeyê',
    lines: marketConversation,
    vocab: marketVocabulary,
    exam: marketExam,
  ),
  ConversationLesson(
    id: 'travel_plan',
    title: 'Planê koçeriyê',
    lines: travelConversation,
    vocab: travelVocabulary,
    exam: travelExam,
  ),
];
