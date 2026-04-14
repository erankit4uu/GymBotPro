import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:gym_bot/core/routes/app_route.dart';

import '../../../../core/theme/app_colors.dart';
import '../bloc/workout_bloc.dart';
import '../widget/workout_list_item.dart';

class WorkoutListPage extends StatefulWidget {
  final String collection;

  const WorkoutListPage({super.key, required this.collection});

  @override
  State<WorkoutListPage> createState() => _WorkoutListPageState();
}

class _WorkoutListPageState extends State<WorkoutListPage> {
  final _scrollController = ScrollController();

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(_onScroll);
  }

  void _onScroll() {
    if (_isBottom) {
      context.read<WorkoutBloc>().add(
          LoadMoreWorkouts(collection: widget.collection));
    }
  }

  bool get _isBottom {
    if (!_scrollController.hasClients) return false;
    final maxScroll = _scrollController.position.maxScrollExtent;
    final currentScroll = _scrollController.offset;
    return currentScroll >= (maxScroll * 0.9); // Trigger at 90% of the way down
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.collection.toUpperCase())),
      body: BlocBuilder<WorkoutBloc, WorkoutState>(
        builder: (context, state) {
          if (state is WorkoutLoaded) {
            return ListView.builder(
              controller: _scrollController,
              itemCount: state.hasReachedMax
                  ? state.workouts.length
                  : state.workouts.length + 1, // Add space for loader
              itemBuilder: (context, index) {
                if (index >= state.workouts.length) {
                  return const Center(child: Padding(
                    padding: EdgeInsets.all(8.0),
                    child: CircularProgressIndicator(),
                  ));
                }
                final workout = state.workouts[index];
                return WorkoutListItem(
                  workout: workout,
                  onTap: () {
                    context.goNamed(AppRouter.activeWorkout, extra: workout);
                  },
                ); // Your custom card
              },
            );
          }
          return const Center(child: CircularProgressIndicator());
        },
      ),
    );
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }
}
