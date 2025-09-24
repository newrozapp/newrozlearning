import 'package:newrozlearning/data/kurmanji_lesson.dart';

class ExamLevel {
  final String id;
  final String title;
  final List<MCQ> questions;
  const ExamLevel({
    required this.id,
    required this.title,
    required this.questions,
  });
}

const levelExams = [
  ExamLevel(
    id: 'A1',
    title: 'A1 – Destpêk',
    questions: [
      MCQ(
        question: 'Wateya "av" çi ye?',
        options: ['Av', 'Nan', 'Çay', 'Qehwê'],
        correctIndex: 0,
      ),
      MCQ(
        question: 'Peyva "dibistan" ji bo çi ye?',
        options: ['Zaninge', 'Dibistan', 'Mijar', 'Mamoste'],
        correctIndex: 1,
      ),
    ],
  ),
  ExamLevel(
    id: 'A2',
    title: 'A2 – Bingeh',
    questions: [
      MCQ(
        question: '"balafir" çi ye?',
        options: ['Şimendifer', 'Otobûs', 'Balafir', 'Kêştî'],
        correctIndex: 2,
      ),
    ],
  ),
  ExamLevel(
    id: 'B1',
    title: 'B1 – Navînê destpêkê',
    questions: [
      MCQ(
        question: 'Kîjan pêvek demê pêşerojê nîşan dide?',
        options: ['di', 'dê', 'ne', 'ji'],
        correctIndex: 1,
      ),
    ],
  ),
  ExamLevel(
    id: 'B2',
    title: 'B2 – Navîn',
    questions: [
      MCQ(
        question: 'Wateya herî nêzîk ya "xwendin" çi ye?',
        options: ['Xwendin/fêr bûn', 'Vexwarin', 'Kirîn', 'Gotin'],
        correctIndex: 0,
      ),
    ],
  ),
  ExamLevel(
    id: 'C1',
    title: 'C1 – Pêşketî',
    questions: [
      MCQ(
        question: 'Di demsa niha de pêveka negasyonê çi ye?',
        options: ['di-', 'na-', 'dê', 'ji'],
        correctIndex: 1,
      ),
    ],
  ),
];
