import 'dart:math';
import 'package:material_ui/material_ui.dart';

class NumberGeneratorPage extends StatefulWidget {
  const NumberGeneratorPage({super.key});

  @override
  State<NumberGeneratorPage> createState() =>
      _NumberGeneratorPageState();
}

class _NumberGeneratorPageState
    extends State<NumberGeneratorPage> {

  final Random _random = Random();

  int? _yourNumber;
  int? _randomNumber;

  int _correct = 0;
  int _incorrect = 0;
  int _attempts = 0;

  bool _waitingForRandom = false;
  bool _gameFinished = false;

  String _message = 'Click Your Number to start!';

  void generateYourNumber() {
    if (_gameFinished || _waitingForRandom) return;

    setState(() {
      _yourNumber = _random.nextInt(100) + 1;
      _randomNumber = null;

      _waitingForRandom = true;

      _message = 'Now click Random Number!';
    });
  }
  
void generateRandomNumber() {
  if (!_waitingForRandom || _gameFinished) return;

  setState(() {
    bool shouldMatch = _random.nextBool();

    if (shouldMatch) {
      _randomNumber = _yourNumber!;
      _correct++;
      _message = 'Correct! Well done!';
    } else {
      do {
        _randomNumber = _random.nextInt(100) + 1;
      } while (_randomNumber == _yourNumber);

      _incorrect++;
      _message = 'Incorrect! Try again.';
    }

    _attempts++;
    _waitingForRandom = false;

    if (_attempts == 10) {
      _gameFinished = true;

      _message = _correct > _incorrect
          ? 'You Win!'
          : 'You Lose!';
    }
  });
}

  void resetGame() {
    setState(() {
      _yourNumber = null;
      _randomNumber = null;

      _correct = 0;
      _incorrect = 0;
      _attempts = 0;

      _waitingForRandom = false;
      _gameFinished = false;

      _message = 'Click Your Number to start!';
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F5F9),

      appBar: AppBar(
        title: const Text('Number Generator'),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),

      body: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),

          child: Column(
            children: [

              const SizedBox(height: 45),

              const Text(
                'Generate Your Numbers!',
                style: TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 40),

              Row(
                mainAxisAlignment:
                    MainAxisAlignment.spaceEvenly,
                children: [

                  numberBox(
                    'Your Number',
                    _yourNumber,
                    onTap: generateYourNumber,
                    enabled: !_waitingForRandom &&
                        !_gameFinished,
                  ),

                  numberBox(
                    'Random Number',
                    _randomNumber,
                    onTap: generateRandomNumber,
                    enabled: _waitingForRandom &&
                        !_gameFinished,
                  ),
                ],
              ),

              const SizedBox(height: 35),

              const Text(
                'Result',
                style: TextStyle(
                  fontSize: 23,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 20),

              Text(
                'Attempts: $_attempts / 10',
                style: const TextStyle(fontSize: 17),
              ),

              const SizedBox(height: 12),

              Text(
                'Correct: $_correct',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.green,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 10),

              Text(
                'Incorrect: $_incorrect',
                style: const TextStyle(
                  fontSize: 18,
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),

              const SizedBox(height: 30),

              Text(
                _message,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: Colors.deepPurple,
                ),
              ),

              const SizedBox(height: 25),

              if (_gameFinished)
                ElevatedButton.icon(
                  onPressed: resetGame,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Play Again'),
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.deepPurple,
                    foregroundColor: Colors.white,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 30,
                      vertical: 15,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  Widget numberBox(
    String title,
    int? number, {
    required VoidCallback onTap,
    required bool enabled,
  }) {
    return Column(
      children: [

        Text(
          title,
          style: const TextStyle(
            fontSize: 14,
            fontWeight: FontWeight.w600,
          ),
        ),

        const SizedBox(height: 12),

        GestureDetector(
          onTap: enabled ? onTap : null,

          child: Container(
            width: 120,
            height: 90,

            alignment: Alignment.center,

            decoration: BoxDecoration(
              color: enabled
                  ? Colors.white
                  : const Color(0xFFECE8F4),

              borderRadius: BorderRadius.circular(15),

              border: Border.all(
                color: Colors.deepPurple,
                width: 2,
              ),
            ),

            child: Text(
              number?.toString() ?? '?',
              style: const TextStyle(
                fontSize: 32,
                fontWeight: FontWeight.bold,
                color: Colors.deepPurple,
              ),
            ),
          ),
        ),

      ],
    );
  }
}
