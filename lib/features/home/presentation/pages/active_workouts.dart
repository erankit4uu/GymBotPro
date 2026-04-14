import 'dart:async';
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/workout.dart';

class ActiveWorkoutPage extends StatefulWidget {
  final Workout workout;

  const ActiveWorkoutPage({super.key, required this.workout});

  @override
  State<ActiveWorkoutPage> createState() => _ActiveWorkoutPageState();
}

class _ActiveWorkoutPageState extends State<ActiveWorkoutPage> {
  int _seconds = 0;
  Timer? _timer;
  bool _isStarted = false;
  int _currentIndex = 0;
  bool _isResting = false;
  int _restSeconds = 60; // Default rest time
  Timer? _restTimer;

  void _startRest() {
    setState(() {
      _isResting = true;
      _restSeconds = 60;
    });

    _restTimer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_restSeconds > 0) {
        setState(() => _restSeconds--);
      } else {
        _endRest();
      }
    });
  }

  void _endRest() {
    _restTimer?.cancel();
    setState(() {
      _isResting = false;
      if (_currentIndex < widget.workout.exercises.length - 1) {
        _currentIndex++;
      }
    });
  }

  void _toggleTimer() {
    if (_isStarted) {
      _timer?.cancel();
    } else {
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        setState(() => _seconds++);
      });
    }
    setState(() => _isStarted = !_isStarted);
  }

  String _formatTime(int seconds) {
    final mins = (seconds ~/ 60).toString().padLeft(2, '0');
    final secs = (seconds % 60).toString().padLeft(2, '0');
    return "$mins:$secs";
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          // Background Image (Beach)
          Image.asset(
            'assets/images/splash.png',
            fit: BoxFit.cover,
            height: double.infinity,
            width: double.infinity,
          ),

          // Glassmorphism Overlay
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
            child: Container(color: Colors.black.withOpacity(0.3)),
          ),
          SafeArea(
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 24),
              child: AnimatedSwitcher(
                duration: const Duration(milliseconds: 500),
                child: _isResting
                    ? _buildRestOverlay()
                    : _buildExerciseContent(), // Move previous Column logic here
              ),
            ),
          ),
          // SafeArea(
          //   child: Padding(
          //     padding: const EdgeInsets.symmetric(horizontal: 24),
          //     child: ,
          //   ),
          // ),
        ],
      ),
    );
  }

  Widget _buildExerciseContent() {
    final currentExercise = widget.workout.exercises[_currentIndex];

    return Column(
      children: [
        // App Bar Area
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            IconButton(
              icon: const Icon(Icons.close, color: Colors.white),
              onPressed: () => context.go('/home'),
            ),
            Text(
              "EXERCISE ${_currentIndex + 1}/${widget.workout.exercises.length}",
              style: const TextStyle(
                color: Colors.white70,
                fontWeight: FontWeight.bold,
              ),
            ),
            const Icon(Icons.more_horiz, color: Colors.white),
          ],
        ),

        const Spacer(),

        // Timer Display
        Text(
          _formatTime(_seconds),
          style: const TextStyle(
            fontSize: 80,
            fontWeight: FontWeight.w200,
            color: Colors.white,
            fontFeatures: [FontFeature.tabularFigures()],
          ),
        ),

        const SizedBox(height: 20),

        // Current Exercise Card
        Container(
          width: double.infinity,
          padding: const EdgeInsets.all(32),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.15),
            borderRadius: BorderRadius.circular(40),
            border: Border.all(color: Colors.white.withOpacity(0.2)),
          ),
          child: Column(
            children: [
              Text(
                currentExercise.name.toUpperCase(),
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                  letterSpacing: 1.5,
                ),
              ),
              const SizedBox(height: 20),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildInfoChip("${currentExercise.sets} Sets"),
                  const SizedBox(width: 10),
                  _buildInfoChip("${currentExercise.reps} Reps"),
                ],
              ),
            ],
          ),
        ),

        const Spacer(),

        // Play/Pause and Next controls
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            GestureDetector(
              onTap: _toggleTimer,
              child: Container(
                height: 80,
                width: 80,
                decoration: const BoxDecoration(
                  color: GymBotColors.primary,
                  shape: BoxShape.circle,
                ),
                child: Icon(
                  _isStarted ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  size: 45,
                  color: GymBotColors.textPrimary,
                ),
              ),
            ),
            const SizedBox(width: 20),
            if (_isStarted)
              GestureDetector(
                onTap: () {
                  if (_currentIndex < widget.workout.exercises.length - 1) {
                    _startRest(); // Instead of just incrementing index
                  } else {
                    _timer?.cancel();
                    _showCompletionSummary(); // Navigate to result screen
                  }
                },
                child: Container(
                  height: 60,
                  width: 60,
                  decoration: BoxDecoration(
                    color: Colors.white.withOpacity(0.2),
                    shape: BoxShape.circle,
                  ),
                  child: const Icon(
                    Icons.skip_next_rounded,
                    color: Colors.white,
                  ),
                ),
              ),
          ],
        ),
        const SizedBox(height: 40),
      ],
    );
  }
  void _showCompletionSummary() {
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      backgroundColor: Colors.transparent,
      builder: (context) => BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
        child: Container(
          height: MediaQuery.of(context).size.height * 0.8,
          decoration: const BoxDecoration(
            color: GymBotColors.background,
            borderRadius: BorderRadius.vertical(top: Radius.circular(40)),
          ),
          padding: const EdgeInsets.all(30),
          child: Column(
            children: [
              const Icon(Icons.stars_rounded, color: GymBotColors.primary, size: 80),
              const SizedBox(height: 20),
              const Text("WORKOUT COMPLETE",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, letterSpacing: 2)),
              const Text("You're one step closer to your goal.", style: TextStyle(color: Colors.grey)),
              const Spacer(),
              _buildSummaryRow("Total Time", _formatTime(_seconds)),
              const Divider(height: 40),
              _buildSummaryRow("Exercises", "${widget.workout.exercises.length}"),
              const Spacer(),
              SizedBox(
                width: double.infinity,
                height: 60,
                child: ElevatedButton(
                  onPressed: () {
                    // Save to History logic here
                    Navigator.of(context).popUntil((route) => route.isFirst);
                  },
                  child: const Text("SAVE & CLOSE"),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildSummaryRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(label, style: const TextStyle(fontSize: 18, color: GymBotColors.textSecondary)),
        Text(value, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
      ],
    );
  }
  Widget _buildRestOverlay() {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        const Text(
          "REST TIME",
          style: TextStyle(
            fontSize: 24,
            fontWeight: FontWeight.bold,
            color: GymBotColors.primary,
            letterSpacing: 5,
          ),
        ),
        const SizedBox(height: 20),
        Stack(
          alignment: Alignment.center,
          children: [
            SizedBox(
              width: 200,
              height: 200,
              child: CircularProgressIndicator(
                value: _restSeconds / 60,
                strokeWidth: 8,
                color: GymBotColors.primary,
                backgroundColor: Colors.white10,
              ),
            ),
            Text(
              "$_restSeconds",
              style: const TextStyle(
                fontSize: 80,
                fontWeight: FontWeight.w200,
                color: Colors.white,
              ),
            ),
          ],
        ),
        const SizedBox(height: 40),
        TextButton(
          onPressed: _endRest,
          child: const Text(
            "SKIP REST",
            style: TextStyle(color: Colors.white70, fontSize: 16),
          ),
        ),
      ],
    );
  }

  Widget _buildInfoChip(String label) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.1),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Text(
        label,
        style: const TextStyle(color: Colors.white, fontSize: 16),
      ),
    );
  }
}
