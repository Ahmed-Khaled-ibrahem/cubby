import 'package:hydrated_bloc/hydrated_bloc.dart';

import 'lesson.dart';

/// The lessons that are done, saved on the phone.
class ProgressCubit extends HydratedCubit<Set<Lesson>> {
  ProgressCubit() : super(const {});

  void markDone(Lesson lesson) {
    if (!state.contains(lesson)) emit({...state, lesson});
  }

  @override
  Set<Lesson> fromJson(Map<String, dynamic> json) {
    final names = json['done'] as List<dynamic>? ?? const [];
    return Lesson.values.where((lesson) => names.contains(lesson.name)).toSet();
  }

  @override
  Map<String, dynamic> toJson(Set<Lesson> state) => {
    'done': [for (final lesson in state) lesson.name],
  };
}
