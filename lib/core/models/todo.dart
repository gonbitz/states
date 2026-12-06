import 'package:equatable/equatable.dart';
import 'package:flutter/foundation.dart';

@immutable
class Todo extends Equatable {
  const Todo({required this.id, required this.text, this.done = false});

  /// Creates a todo with a unique id, even when several are created within
  /// the same microsecond.
  factory Todo.create(String text) => Todo(
    id: '${DateTime.now().microsecondsSinceEpoch}-${_sequence++}',
    text: text,
  );

  static int _sequence = 0;

  final String id;
  final String text;
  final bool done;

  Todo copyWith({String? text, bool? done}) =>
      Todo(id: id, text: text ?? this.text, done: done ?? this.done);

  @override
  List<Object> get props => [id, text, done];
}
