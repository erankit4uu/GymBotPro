import 'package:cloud_firestore/cloud_firestore.dart';

final FirebaseFirestore db = FirebaseFirestore.instance;

Future<void> seedWorkouts() async {
  final batch = db.batch();

  List<Map<String, dynamic>> workouts = [
    // 🟢 BEGINNER
    {
      "id": "beginner_full_body_1",
      "name": "Beginner Full Body Foundation",
      "level": "beginner",
      "category": "strength",
      "duration": 30,
      "exercises": [
        {"name": "Bodyweight Squats", "reps": 12, "sets": 3, "rest": 60},
        {"name": "Knee Push Ups", "reps": 10, "sets": 3, "rest": 60},
        {"name": "Glute Bridges", "reps": 15, "sets": 3},
        {"name": "Plank", "duration": 30}
      ]
    },

    {
      "id": "beginner_push_1",
      "name": "Beginner Push Day",
      "level": "beginner",
      "category": "push",
      "duration": 35,
      "exercises": [
        {"name": "Incline Push Ups", "reps": 10, "sets": 3},
        {"name": "Dumbbell Shoulder Press", "reps": 12, "sets": 3},
        {"name": "Tricep Dips", "reps": 8, "sets": 3},
        {"name": "Lateral Raises", "reps": 12, "sets": 3}
      ]
    },

    // 🟡 INTERMEDIATE
    {
      "id": "intermediate_push_1",
      "name": "Push Day Hypertrophy",
      "level": "intermediate",
      "category": "push",
      "duration": 50,
      "exercises": [
        {"name": "Bench Press", "reps": 8, "sets": 4, "rest": 90},
        {"name": "Incline Dumbbell Press", "reps": 10, "sets": 3},
        {"name": "Shoulder Press", "reps": 8, "sets": 3},
        {"name": "Tricep Pushdown", "reps": 12, "sets": 3}
      ]
    },

    {
      "id": "intermediate_pull_1",
      "name": "Pull Day Strength",
      "level": "intermediate",
      "category": "pull",
      "duration": 50,
      "exercises": [
        {"name": "Pull Ups", "reps": 6, "sets": 4},
        {"name": "Barbell Rows", "reps": 8, "sets": 4},
        {"name": "Face Pulls", "reps": 12, "sets": 3},
        {"name": "Bicep Curls", "reps": 10, "sets": 3}
      ]
    },

    // 🔴 ADVANCED
    {
      "id": "advanced_push_1",
      "name": "Advanced Push Power",
      "level": "advanced",
      "category": "push",
      "duration": 60,
      "exercises": [
        {"name": "Barbell Bench Press", "reps": 5, "sets": 5, "rest": 120},
        {"name": "Incline Bench Press", "reps": 6, "sets": 4},
        {"name": "Arnold Press", "reps": 8, "sets": 3},
        {"name": "Weighted Dips", "reps": 8, "sets": 3}
      ]
    }
  ];

  // 🔁 Auto-generate more workouts (to reach 50+)
  for (int i = 2; i <= 20; i++) {
    workouts.add({
      "id": "beginner_full_body_$i",
      "name": "Beginner Full Body $i",
      "level": "beginner",
      "category": "strength",
      "duration": 30,
      "exercises": [
        {"name": "Squats", "reps": 12, "sets": 3},
        {"name": "Push Ups", "reps": 10, "sets": 3},
        {"name": "Plank", "duration": 30}
      ]
    });
  }

  // 📤 Upload using batch
  for (var workout in workouts) {
    final docRef = db.collection("workouts").doc(workout["id"]);

    batch.set(docRef, {
      "name": workout["name"],
      "level": workout["level"],
      "category": workout["category"],
      "duration": workout["duration"],
      "exercises": workout["exercises"],
      "isActive": true,
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }

  await batch.commit();

  print("🔥 Workouts seeded successfully!");
}

Future<void> seedHomeWorkouts() async {
  final batch = db.batch();

  List<Map<String, dynamic>> workouts = [];

  List<Map<String, dynamic>> workoutTemplates = [
    {
      "category": "full_body",
      "exercises": [
        {"name": "Jumping Jacks", "duration": 40},
        {"name": "Push Ups", "reps": 12, "sets": 3},
        {"name": "Bodyweight Squats", "reps": 15, "sets": 3},
        {"name": "Plank", "duration": 30}
      ]
    },
    {
      "category": "core",
      "exercises": [
        {"name": "Sit Ups", "reps": 20, "sets": 3},
        {"name": "Leg Raises", "reps": 15, "sets": 3},
        {"name": "Mountain Climbers", "duration": 30},
        {"name": "Plank", "duration": 45}
      ]
    },
    {
      "category": "cardio",
      "exercises": [
        {"name": "High Knees", "duration": 40},
        {"name": "Burpees", "reps": 10, "sets": 3},
        {"name": "Jump Squats", "reps": 12, "sets": 3},
        {"name": "Rest", "duration": 30}
      ]
    },
    {
      "category": "lower_body",
      "exercises": [
        {"name": "Squats", "reps": 15, "sets": 3},
        {"name": "Lunges", "reps": 12, "sets": 3},
        {"name": "Glute Bridge", "reps": 15, "sets": 3},
        {"name": "Wall Sit", "duration": 40}
      ]
    },
    {
      "category": "upper_body",
      "exercises": [
        {"name": "Push Ups", "reps": 12, "sets": 3},
        {"name": "Pike Push Ups", "reps": 8, "sets": 3},
        {"name": "Chair Dips", "reps": 10, "sets": 3},
        {"name": "Plank Shoulder Tap", "reps": 20, "sets": 3}
      ]
    },
    {
      "category": "mobility",
      "exercises": [
        {"name": "Arm Circles", "duration": 60},
        {"name": "Hip Openers", "duration": 60},
        {"name": "Toe Touch Stretch", "duration": 60},
        {"name": "Cat Cow Stretch", "duration": 60}
      ]
    }
  ];

  // Generate 50 workouts
  for (int i = 1; i <= 50; i++) {
    final template = workoutTemplates[i % workoutTemplates.length];

    String level = i <= 15
        ? "beginner"
        : i <= 35
        ? "intermediate"
        : "advanced";

    workouts.add({
      "id": "home_$i",
      "name": "${level.toUpperCase()} HOME Workout $i",
      "level": level,
      "category": template["category"],
      "duration": 15 + (i % 4) * 5,
      "exercises": template["exercises"],
    });
  }

  // Upload
  for (var workout in workouts) {
    final ref = db.collection("home_workouts").doc(workout["id"]);

    batch.set(ref, {
      "name": workout["name"],
      "level": workout["level"],
      "category": workout["category"],
      "duration": workout["duration"],
      "exercises": workout["exercises"],
      "isActive": true,
      "createdAt": FieldValue.serverTimestamp(),
      "updatedAt": FieldValue.serverTimestamp(),
    });
  }

  await batch.commit();

  print("🔥 50 Home Workouts Added!");
}