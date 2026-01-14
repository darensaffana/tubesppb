import 'package:flutter/material.dart';
import 'dart:async';

void main() {
  runApp(const QuizzifApp());
}

class QuizzifApp extends StatelessWidget {
  const QuizzifApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'QUIZZIF',
      theme: ThemeData(
        primarySwatch: Colors.blue,
        fontFamily: 'SF Pro',
      ),
      home: const SplashScreen(),
      debugShowCheckedModeBanner: false,
    );
  }
}

// Splash Screen
class SplashScreen extends StatefulWidget {
  const SplashScreen({Key? key}) : super(key: key);

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  double _progress = 0.0;

  @override
  void initState() {
    super.initState();
    _startLoading();
  }

  void _startLoading() {
    Timer.periodic(const Duration(milliseconds: 30), (timer) {
      setState(() {
        _progress += 0.01;
        if (_progress >= 1.0) {
          timer.cancel();
          Navigator.pushReplacement(
            context,
            MaterialPageRoute(builder: (context) => const ModeSelectionScreen()),
          );
        }
      });
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF2196F3), Color(0xFF1976D2)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Spacer(),
                Container(
                  width: 200,
                  height: 200,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: const Icon(
                    Icons.smart_toy_rounded,
                    size: 120,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 40),
                const Text(
                  'QUIZZIF',
                  style: TextStyle(
                    fontSize: 48,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 24),
                const Padding(
                  padding: EdgeInsets.symmetric(horizontal: 32.0),
                  child: Text(
                    'QUIZZIF offers informatics quizzes designed to sharpen your understanding, making every session engaging. Discover new knowledge every day.',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 16,
                      color: Colors.white,
                      height: 1.5,
                    ),
                  ),
                ),
                const Spacer(),
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: List.generate(3, (index) {
                    return Container(
                      margin: const EdgeInsets.symmetric(horizontal: 4),
                      width: index == 0 ? 24 : 8,
                      height: 8,
                      decoration: BoxDecoration(
                        color: index == 0 ? Colors.white : Colors.white.withOpacity(0.4),
                        borderRadius: BorderRadius.circular(4),
                      ),
                    );
                  }),
                ),
                const SizedBox(height: 24),
                const Text(
                  'Loading...',
                  style: TextStyle(
                    fontSize: 18,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 8,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.3),
                    borderRadius: BorderRadius.circular(4),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(4),
                    child: LinearProgressIndicator(
                      value: _progress,
                      backgroundColor: Colors.transparent,
                      valueColor: const AlwaysStoppedAnimation<Color>(Colors.orange),
                    ),
                  ),
                ),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

// Mode Selection Screen (Classic or Arcade)
class ModeSelectionScreen extends StatelessWidget {
  const ModeSelectionScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
          ),
        ),
        child: SafeArea(
          child: Padding(
            padding: const EdgeInsets.all(24.0),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Text(
                  'Choose Your Mode',
                  style: TextStyle(
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                    color: Colors.white,
                  ),
                ),
                const SizedBox(height: 60),
                
                // Classic Mode Button
                _ModeCard(
                  title: 'Classic',
                  description: 'Traditional quiz mode with mixed questions',
                  icon: Icons.quiz,
                  color: const Color(0xFF2196F3),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const QuizScreen(mode: 'classic'),
                      ),
                    );
                  },
                ),
                
                const SizedBox(height: 24),
                
                // Arcade Mode Button
                _ModeCard(
                  title: 'Arcade',
                  description: 'Choose category and difficulty level',
                  icon: Icons.sports_esports,
                  color: const Color(0xFF00BCD4),
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const ArcadeCategoryScreen(),
                      ),
                    );
                  },
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _ModeCard extends StatelessWidget {
  final String title;
  final String description;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const _ModeCard({
    required this.title,
    required this.description,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          boxShadow: [
            BoxShadow(
              color: color.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: Row(
          children: [
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: color.withOpacity(0.1),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Icon(icon, color: color, size: 40),
            ),
            const SizedBox(width: 20),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: TextStyle(
                      fontSize: 24,
                      fontWeight: FontWeight.bold,
                      color: color,
                    ),
                  ),
                  const SizedBox(height: 4),
                  Text(
                    description,
                    style: TextStyle(
                      fontSize: 14,
                      color: Colors.grey[600],
                    ),
                  ),
                ],
              ),
            ),
            Icon(Icons.arrow_forward_ios, color: color),
          ],
        ),
      ),
    );
  }
}

// Arcade Category Screen
class ArcadeCategoryScreen extends StatelessWidget {
  const ArcadeCategoryScreen({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text(
                      'Arcade',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Robot Icon
              const Icon(
                Icons.smart_toy_rounded,
                size: 100,
                color: Colors.white,
              ),
              
              const SizedBox(height: 24),
              
              const Padding(
                padding: EdgeInsets.symmetric(horizontal: 32.0),
                child: Text(
                  'Choose your category',
                  textAlign: TextAlign.center,
                  style: TextStyle(
                    fontSize: 20,
                    color: Colors.white,
                    fontWeight: FontWeight.w500,
                  ),
                ),
              ),
              
              const SizedBox(height: 32),
              
              // Category Buttons
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: ListView(
                    children: [
                      _CategoryButton(
                        title: 'History',
                        color: const Color(0xFF4CAF50),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ArcadeLevelScreen(category: 'History'),
                            ),
                          );
                        },
                      ),
                      _CategoryButton(
                        title: 'Maths',
                        color: const Color(0xFF2196F3),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ArcadeLevelScreen(category: 'Maths'),
                            ),
                          );
                        },
                      ),
                      _CategoryButton(
                        title: 'Science',
                        color: const Color(0xFFFF9800),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ArcadeLevelScreen(category: 'Science'),
                            ),
                          );
                        },
                      ),
                      _CategoryButton(
                        title: 'Technology',
                        color: const Color(0xFFE91E63),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ArcadeLevelScreen(category: 'Technology'),
                            ),
                          );
                        },
                      ),
                      _CategoryButton(
                        title: 'Movies',
                        color: const Color(0xFF9C27B0),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ArcadeLevelScreen(category: 'Movies'),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _CategoryButton extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _CategoryButton({
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 12.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// Arcade Level Screen
class ArcadeLevelScreen extends StatelessWidget {
  final String category;

  const ArcadeLevelScreen({Key? key, required this.category}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Container(
        decoration: const BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
            colors: [Color(0xFF1976D2), Color(0xFF2196F3)],
          ),
        ),
        child: SafeArea(
          child: Column(
            children: [
              // Header
              Padding(
                padding: const EdgeInsets.all(16.0),
                child: Row(
                  children: [
                    IconButton(
                      icon: const Icon(Icons.arrow_back, color: Colors.white),
                      onPressed: () => Navigator.pop(context),
                    ),
                    const Text(
                      'Arcade',
                      style: TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
              ),
              
              // Robot Icon
              const Icon(
                Icons.smart_toy_rounded,
                size: 100,
                color: Colors.white,
              ),
              
              const SizedBox(height: 24),
              
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32.0),
                child: Column(
                  children: [
                    const Text(
                      'Choose your Level',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 20,
                        color: Colors.white,
                        fontWeight: FontWeight.w500,
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'QUIZZIF offers Informatics quizzes designed to sharpen your understanding, making every session engaging. Discover new knowledge every day.',
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 14,
                        color: Colors.white.withOpacity(0.9),
                        height: 1.4,
                      ),
                    ),
                  ],
                ),
              ),
              
              const SizedBox(height: 32),
              
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: List.generate(3, (index) {
                  return Container(
                    margin: const EdgeInsets.symmetric(horizontal: 4),
                    width: 8,
                    height: 8,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.4),
                      shape: BoxShape.circle,
                    ),
                  );
                }),
              ),
              
              const SizedBox(height: 24),
              
              // Level Buttons
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 24.0),
                  child: ListView(
                    children: [
                      _LevelButton(
                        title: 'Easy',
                        color: const Color(0xFF4CAF50),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => QuizScreen(
                                mode: 'arcade',
                                category: category,
                                level: 'Easy',
                              ),
                            ),
                          );
                        },
                      ),
                      _LevelButton(
                        title: 'Medium',
                        color: const Color(0xFFFF9800),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => QuizScreen(
                                mode: 'arcade',
                                category: category,
                                level: 'Medium',
                              ),
                            ),
                          );
                        },
                      ),
                      _LevelButton(
                        title: 'Hard',
                        color: const Color(0xFFE53935),
                        onTap: () {
                          Navigator.push(
                            context,
                            MaterialPageRoute(
                              builder: (context) => QuizScreen(
                                mode: 'arcade',
                                category: category,
                                level: 'Hard',
                              ),
                            ),
                          );
                        },
                      ),
                    ],
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _LevelButton extends StatelessWidget {
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _LevelButton({
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: ElevatedButton(
        onPressed: onTap,
        style: ElevatedButton.styleFrom(
          backgroundColor: color,
          padding: const EdgeInsets.symmetric(vertical: 20),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
          elevation: 4,
        ),
        child: Text(
          title,
          style: const TextStyle(
            fontSize: 18,
            fontWeight: FontWeight.bold,
            color: Colors.white,
          ),
        ),
      ),
    );
  }
}

// Quiz Question Model
class QuizQuestion {
  final String question;
  final List<String> options;
  final int correctAnswer;
  final String category;
  final String level;

  QuizQuestion({
    required this.question,
    required this.options,
    required this.correctAnswer,
    this.category = 'general',
    this.level = 'medium',
  });
}

// Quiz Data Repository
class QuizData {
  static List<QuizQuestion> getQuestions({String mode = 'classic', String? category, String? level}) {
    if (mode == 'classic') {
      return _classicQuestions;
    } else {
      return _arcadeQuestions
          .where((q) => 
            (category == null || q.category == category) &&
            (level == null || q.level == level))
          .toList();
    }
  }

  static final List<QuizQuestion> _classicQuestions = [
    QuizQuestion(
      question: 'Which spell is used to disarm an opponent in Harry Potter?',
      options: ['Expelliarmus', 'Stupefy', 'Petrificus Totalus', 'Confringo'],
      correctAnswer: 0,
    ),
    QuizQuestion(
      question: 'What is the name of Harry Potter\'s owl?',
      options: ['Errol', 'Pigwidgeon', 'Hedwig', 'Scabbers'],
      correctAnswer: 2,
    ),
    QuizQuestion(
      question: 'Which house does Harry Potter belong to?',
      options: ['Slytherin', 'Hufflepuff', 'Ravenclaw', 'Gryffindor'],
      correctAnswer: 3,
    ),
    QuizQuestion(
      question: 'What platform do students use to board the Hogwarts Express?',
      options: ['Platform 9', 'Platform 9¾', 'Platform 10', 'Platform 8½'],
      correctAnswer: 1,
    ),
    QuizQuestion(
      question: 'Who is the headmaster of Hogwarts?',
      options: ['Severus Snape', 'Albus Dumbledore', 'Minerva McGonagall', 'Rubeus Hagrid'],
      correctAnswer: 1,
    ),
    QuizQuestion(
      question: 'What is the name of the dark wizard Harry Potter must defeat?',
      options: ['Voldemort', 'Grindelwald', 'Bellatrix', 'Lucius'],
      correctAnswer: 0,
    ),
    QuizQuestion(
      question: 'What position does Harry play in Quidditch?',
      options: ['Keeper', 'Beater', 'Seeker', 'Chaser'],
      correctAnswer: 2,
    ),
    QuizQuestion(
      question: 'What is the name of Ron Weasley\'s rat?',
      options: ['Hedwig', 'Crookshanks', 'Scabbers', 'Fang'],
      correctAnswer: 2,
    ),
    QuizQuestion(
      question: 'Which spell is used for levitation?',
      options: ['Alohomora', 'Lumos', 'Wingardium Leviosa', 'Accio'],
      correctAnswer: 2,
    ),
    QuizQuestion(
      question: 'What is Hermione\'s cat\'s name?',
      options: ['Scabbers', 'Crookshanks', 'Mrs. Norris', 'Fang'],
      correctAnswer: 1,
    ),
  ];

  static final List<QuizQuestion> _arcadeQuestions = [
    // History - Easy
    QuizQuestion(
      question: 'Who was the first President of the United States?',
      options: ['Thomas Jefferson', 'George Washington', 'Abraham Lincoln', 'John Adams'],
      correctAnswer: 1,
      category: 'History',
      level: 'Easy',
    ),
    QuizQuestion(
      question: 'In which year did World War II end?',
      options: ['1943', '1944', '1945', '1946'],
      correctAnswer: 2,
      category: 'History',
      level: 'Easy',
    ),
    
    // History - Medium
    QuizQuestion(
      question: 'Which empire was ruled by Julius Caesar?',
      options: ['Greek Empire', 'Roman Empire', 'Ottoman Empire', 'Persian Empire'],
      correctAnswer: 1,
      category: 'History',
      level: 'Medium',
    ),
    
    // History - Hard
    QuizQuestion(
      question: 'What year did the Berlin Wall fall?',
      options: ['1987', '1988', '1989', '1990'],
      correctAnswer: 2,
      category: 'History',
      level: 'Hard',
    ),
    
    // Maths - Easy
    QuizQuestion(
      question: 'What is 5 + 7?',
      options: ['10', '11', '12', '13'],
      correctAnswer: 2,
      category: 'Maths',
      level: 'Easy',
    ),
    QuizQuestion(
      question: 'What is 10 × 10?',
      options: ['50', '100', '110', '120'],
      correctAnswer: 1,
      category: 'Maths',
      level: 'Easy',
    ),
    
    // Maths - Medium
    QuizQuestion(
      question: 'What is the square root of 144?',
      options: ['10', '11', '12', '13'],
      correctAnswer: 2,
      category: 'Maths',
      level: 'Medium',
    ),
    
    // Maths - Hard
    QuizQuestion(
      question: 'What is the value of π (pi) to 2 decimal places?',
      options: ['3.12', '3.14', '3.16', '3.18'],
      correctAnswer: 1,
      category: 'Maths',
      level: 'Hard',
    ),
    
    // Science - Easy
    QuizQuestion(
      question: 'What planet is known as the Red Planet?',
      options: ['Venus', 'Mars', 'Jupiter', 'Saturn'],
      correctAnswer: 1,
      category: 'Science',
      level: 'Easy',
    ),
    QuizQuestion(
      question: 'How many legs does a spider have?',
      options: ['6', '8', '10', '12'],
      correctAnswer: 1,
      category: 'Science',
      level: 'Easy',
    ),
    
    // Science - Medium
    QuizQuestion(
      question: 'What is the chemical symbol for gold?',
      options: ['Go', 'Gd', 'Au', 'Ag'],
      correctAnswer: 2,
      category: 'Science',
      level: 'Medium',
    ),
    
    // Science - Hard
    QuizQuestion(
      question: 'What is the powerhouse of the cell?',
      options: ['Nucleus', 'Ribosome', 'Mitochondria', 'Chloroplast'],
      correctAnswer: 2,
      category: 'Science',
      level: 'Hard',
    ),
    
    // Technology - Easy
    QuizQuestion(
      question: 'What does CPU stand for?',
      options: ['Central Process Unit', 'Central Processing Unit', 'Computer Personal Unit', 'Central Processor Unit'],
      correctAnswer: 1,
      category: 'Technology',
      level: 'Easy',
    ),
    
    // Technology - Medium
    QuizQuestion(
      question: 'Who founded Microsoft?',
      options: ['Steve Jobs', 'Bill Gates', 'Mark Zuckerberg', 'Elon Musk'],
      correctAnswer: 1,
      category: 'Technology',
      level: 'Medium',
    ),
    
    // Technology - Hard
    QuizQuestion(
      question: 'What year was the first iPhone released?',
      options: ['2005', '2006', '2007', '2008'],
      correctAnswer: 2,
      category: 'Technology',
      level: 'Hard',
    ),
    
    // Movies - Easy
    QuizQuestion(
      question: 'Who played Iron Man in the Marvel movies?',
      options: ['Chris Evans', 'Chris Hemsworth', 'Robert Downey Jr.', 'Mark Ruffalo'],
      correctAnswer: 2,
      category: 'Movies',
      level: 'Easy',
    ),
    
    // Movies - Medium
    QuizQuestion(
      question: 'Which movie won the Oscar for Best Picture in 1994?',
      options: ['Pulp Fiction', 'Forrest Gump', 'The Shawshank Redemption', 'The Lion King'],
      correctAnswer: 1,
      category: 'Movies',
      level: 'Medium',
    ),
    
    // Movies - Hard
    QuizQuestion(
      question: 'What is the highest-grossing film of all time?',
      options: ['Avatar', 'Avengers: Endgame', 'Titanic', 'Star Wars: The Force Awakens'],
      correctAnswer: 0,
      category: 'Movies',
      level: 'Hard',
    ),
  ];
}

// Quiz Screen
class QuizScreen extends StatefulWidget {
  final String mode;
  final String? category;
  final String? level;

  const QuizScreen({
    Key? key,
    required this.mode,
    this.category,
    this.level,
  }) : super(key: key);

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  int currentQuestion = 0;
  int? selectedAnswer;
  bool showFeedback = false;
  int correctAnswers = 0;
  int totalTime = 0;
  Timer? _timer;
  late List<QuizQuestion> questions;

  @override
  void initState() {
    super.initState();
    questions = QuizData.getQuestions(
      mode: widget.mode,
      category: widget.category,
      level: widget.level,
    );
    _startTimer();
  }

  void _startTimer() {
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      setState(() {
        totalTime++;
      });
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  void _selectAnswer(int index) {
    if (showFeedback) return;
    
    setState(() {
      selectedAnswer = index;
      showFeedback = true;
      if (index == questions[currentQuestion].correctAnswer) {
        correctAnswers++;
      }
    });

    Future.delayed(const Duration(seconds: 2), () {
      if (currentQuestion < questions.length - 1) {
        setState(() {
          currentQuestion++;
          selectedAnswer = null;
          showFeedback = false;
        });
      } else {
        _timer?.cancel();
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (context) => ResultScreen(
              correctAnswers: correctAnswers,
              totalQuestions: questions.length,
              totalTime: totalTime,
              mode: widget.mode,
              category: widget.category,
              level: widget.level,
            ),
          ),
        );
      }
    });
  }

  Color _getButtonColor(int index) {
    if (!showFeedback) {
      return const Color(0xFF2196F3);
    }
    
    if (index == questions[currentQuestion].correctAnswer) {
      return const Color(0xFF4CAF50);
    }
    
    if (index == selectedAnswer && index != questions[currentQuestion].correctAnswer) {
      return const Color(0xFFFF5252);
    }
    
    return const Color(0xFFFF5252).withOpacity(0.5);
  }

  IconData? _getButtonIcon(int index) {
    if (!showFeedback) return null;
    
    if (index == questions[currentQuestion].correctAnswer) {
      return Icons.check_circle;
    }
    
    if (index == selectedAnswer && index != questions[currentQuestion].correctAnswer) {
      return Icons.cancel;
    }
    
    return Icons.cancel;
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];
    final isCorrect = showFeedback && selectedAnswer == question.correctAnswer;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: const Icon(Icons.access_time, color: Colors.black),
        title: const Text(
          '9:41',
          style: TextStyle(color: Colors.black, fontSize: 16),
        ),
        actions: [
          IconButton(
            icon: const Icon(Icons.close, color: Colors.black),
            onPressed: () {
              Navigator.of(context).popUntil((route) => route.isFirst);
            },
          ),
        ],
      ),
      body: SafeArea(
        child: Column(
          children: [
            if (showFeedback)
              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(16),
                color: isCorrect ? const Color(0xFF4CAF50) : const Color(0xFFFF5252),
                child: Column(
                  children: [
                    Text(
                      isCorrect ? 'Correct!' : 'Incorrect!',
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 24,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                    if (!isCorrect)
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          'That was close',
                          style: TextStyle(
                            color: Color(0xFFFF5252),
                            fontWeight: FontWeight.w500,
                          ),
                        ),
                      ),
                    if (isCorrect)
                      Container(
                        margin: const EdgeInsets.only(top: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: const Text(
                          '+3/5',
                          style: TextStyle(
                            color: Color(0xFF4CAF50),
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ),
                  ],
                ),
              ),
            
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  Text(
                    '${currentQuestion + 1}/${questions.length}',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.all(12),
                    decoration: const BoxDecoration(
                      color: Color(0xFF2196F3),
                      shape: BoxShape.circle,
                    ),
                    child: Text(
                      '${6 - (totalTime % 7)}',
                      style: const TextStyle(
                        color: Colors.white,
                        fontWeight: FontWeight.bold,
                        fontSize: 18,
                      ),
                    ),
                  ),
                ],
              ),
            ),
            
            const Icon(
              Icons.smart_toy_rounded,
              size: 80,
              color: Color(0xFF2196F3),
            ),
            
            const SizedBox(height: 24),
            
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24.0),
              child: Text(
                question.question,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                  height: 1.4,
                ),
              ),
            ),
            
            const SizedBox(height: 32),
            
            Expanded(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 24.0),
                child: ListView.builder(
                  itemCount: question.options.length,
                  itemBuilder: (context, index) {
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 12.0),
                      child: ElevatedButton(
                        onPressed: () => _selectAnswer(index),
                        style: ElevatedButton.styleFrom(
                          backgroundColor: _getButtonColor(index),
                          padding: const EdgeInsets.symmetric(vertical: 18),
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(12),
                          ),
                          elevation: 0,
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Text(
                              question.options[index],
                              style: const TextStyle(
                                fontSize: 16,
                                fontWeight: FontWeight.w600,
                                color: Colors.white,
                              ),
                            ),
                            if (_getButtonIcon(index) != null) ...[
                              const SizedBox(width: 8),
                              Icon(
                                _getButtonIcon(index),
                                color: Colors.white,
                                size: 20,
                              ),
                            ],
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
            ),
            
            const SizedBox(height: 24),
          ],
        ),
      ),
    );
  }
}

// Result Screen
class ResultScreen extends StatelessWidget {
  final int correctAnswers;
  final int totalQuestions;
  final int totalTime;
  final String mode;
  final String? category;
  final String? level;

  const ResultScreen({
    Key? key,
    required this.correctAnswers,
    required this.totalQuestions,
    required this.totalTime,
    required this.mode,
    this.category,
    this.level,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percentage = (correctAnswers / totalQuestions * 100).round();
    final avgTime = totalTime ~/ totalQuestions;
    final score = correctAnswers * 50;
    final coinsEarned = correctAnswers * 10;

    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        backgroundColor: Colors.white,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(Icons.close, color: Color(0xFF2196F3)),
          onPressed: () {
            Navigator.of(context).popUntil((route) => route.isFirst);
          },
        ),
        title: const Text(
          'Result',
          style: TextStyle(color: Color(0xFF2196F3), fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
      ),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: Column(
            children: [
              const Spacer(),
              
              const Icon(
                Icons.emoji_events,
                size: 120,
                color: Color(0xFFFFD700),
              ),
              
              const SizedBox(height: 24),
              
              const Text(
                'Your Achievements',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
              ),
              
              const SizedBox(height: 32),
              
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.workspace_premium,
                      value: '$correctAnswers/$totalQuestions',
                      label: 'Score',
                      color: const Color(0xFFFF5252),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.stars,
                      value: '$percentage%',
                      label: 'Accuracy',
                      color: const Color(0xFFFFB300),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              Row(
                children: [
                  Expanded(
                    child: _StatCard(
                      icon: Icons.emoji_events_outlined,
                      value: '$score',
                      label: 'Rank',
                      color: const Color(0xFF4CAF50),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _StatCard(
                      icon: Icons.check_circle_outline,
                      value: '$coinsEarned',
                      label: 'Coins Earned',
                      color: const Color(0xFF2196F3),
                    ),
                  ),
                ],
              ),
              
              const Spacer(),
              
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        if (mode == 'arcade') {
                          Navigator.pushAndRemoveUntil(
                            context,
                            MaterialPageRoute(
                              builder: (context) => const ArcadeCategoryScreen(),
                            ),
                            (route) => false,
                          );
                        } else {
                          Navigator.of(context).popUntil((route) => route.isFirst);
                        }
                      },
                      icon: const Icon(Icons.refresh),
                      label: const Text('Retry'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2196F3),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: ElevatedButton.icon(
                      onPressed: () {
                        Navigator.pushAndRemoveUntil(
                          context,
                          MaterialPageRoute(
                            builder: (context) => const ModeSelectionScreen(),
                          ),
                          (route) => false,
                        );
                      },
                      icon: const Icon(Icons.home),
                      label: const Text('Home'),
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF2196F3),
                        padding: const EdgeInsets.symmetric(vertical: 16),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(12),
                        ),
                      ),
                    ),
                  ),
                ],
              ),
              
              const SizedBox(height: 12),
              
              SizedBox(
                width: double.infinity,
                child: ElevatedButton.icon(
                  onPressed: () {},
                  icon: const Icon(Icons.share),
                  label: const Text('Share'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: const Color(0xFF2196F3),
                    padding: const EdgeInsets.symmetric(vertical: 16),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(12),
                    ),
                  ),
                ),
              ),
              
              const SizedBox(height: 24),
            ],
          ),
        ),
      ),
    );
  }
}

class _StatCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _StatCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.grey[50],
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Colors.grey[200]!),
      ),
      child: Column(
        children: [
          Icon(icon, color: color, size: 24),
          const SizedBox(height: 8),
          Text(
            value,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: color,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            label,
            style: TextStyle(
              fontSize: 12,
              color: Colors.grey[600],
            ),
            textAlign: TextAlign.center,
          ),
        ],
      ),
    );
  }
}