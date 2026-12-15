import '../models/question.dart';
import '../models/quiz.dart';
import '../models/app_user.dart';
import '../models/score_entry.dart';

class MockData {
  MockData._();

  // ---------- KVIZ ----------
  static const Quiz todayQuiz = Quiz(
    id: 'quiz_001',
    date: '2026-12-14',
    questions: [
      // Nivo 5: najlaksi
      Question(
        id: 'q1',
        level: 5,
        prompt: 'Spanci koji su igrali za Chelsea',
        answers: [
          'Fernando Torres',
          'Cesc Fabregas',
          'Diego Costa',
          'Pedro',
          'Marcos Alonso',
          'Cesar Azpilicueta',
          'Juan Mata',
          'Oriol Romeu',
          'Marc Cucurella',
          'Kepa Arrizabalaga',
          'Alvaro Morata',
        ],
      ),
      // Nivo 4
      Question(
        id: 'q2',
        level: 4,
        prompt: 'Englezi koji su igrali za Real Madrid',
        answers: [
          'David Beckham',
          'Steve McManaman',
          'Michael Owen',
          'Jude Bellingham',
          'Laurie Cunningham',
          'Trent Alexander-Arnold',
          'Jonathan Woodgate',
        ],
      ),
      // Nivo 3
      Question(
        id: 'q3',
        level: 3,
        prompt: 'Igraci koji su igrali za Barcelonu i Real Madrid',
        answers: [
          'Luis Figo',
          'Michael Laudrup',
          'Luis Enrique',
          'Samuel Eto\'o',
          'Ronaldo Nazario',
          'Javier Saviola',
          'Bernd Schuster',
        ],
      ),
      // Nivo 2
      Question(
        id: 'q4',
        level: 2,
        prompt: 'Igraci koji su osvojili Zlatnu kopacku i igrali za Juventus',
        answers: [
          'Cristiano Ronaldo',
          'Luca Toni',
          'Mauro Icardi',
          'Gonzalo Higuain',
          'Edin Dzeko'
        ],
      ),
      // Nivo 1: najtezi
      Question(
        id: 'q5',
        level: 1,
        prompt: 'Kineski igrac koji je igrao za Manchester United',
        answers: [
          'Dong Fangzhuo',
        ],
      ),
    ],
  );

static List<String> get allPlayers {
    final fromQuiz = todayQuiz.questions.expand((q) => q.answers);
    final decoys = [
      'Lionel Messi',
      'Neymar',
      'Zlatan Ibrahimovic',
      'Thierry Henry',
      'Eden Hazard',
      'Didier Drogba',
      'Frank Lampard',
      'Wayne Rooney',
      'Karim Benzema',
      'Sergio Ramos',
      'Gareth Bale',
      'Mohamed Salah',
    ];
    final all = {...fromQuiz, ...decoys}.toList()..sort();
    return all;
  }

  // ---------- KORISNICI ----------
  static const AppUser demoUser = AppUser(
    id: 'user_001',
    username: 'Marko',
    email: 'marko@test.com',
  );

  static const AppUser demoAdmin = AppUser(
    id: 'admin_001',
    username: 'Admin',
    email: 'admin@test.com',
    isAdmin: true,
  );

  // ---------- REZULTATI ZA LEADERBOARD ----------
  static const List<ScoreEntry> scores = [
    ScoreEntry(userId: 'u1', username: 'Nikola', quizDate: '2026-12-14', points: 87),
    ScoreEntry(userId: 'u2', username: 'Ana', quizDate: '2026-12-14', points: 72),
    ScoreEntry(userId: 'u3', username: 'Stefan', quizDate: '2026-12-14', points: 55),
    ScoreEntry(userId: 'u4', username: 'Jelena', quizDate: '2026-12-14', points: 44),
    ScoreEntry(userId: 'u5', username: 'Marko', quizDate: '2026-12-14', points: 30),
    ScoreEntry(userId: 'u1', username: 'Nikola', quizDate: '2026-12-13', points: 90),
    ScoreEntry(userId: 'u2', username: 'Ana', quizDate: '2026-12-13', points: 65),
    ScoreEntry(userId: 'u3', username: 'Stefan', quizDate: '2026-12-13', points: 80),
  ];
}