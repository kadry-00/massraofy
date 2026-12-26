import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class ReminderState extends Equatable {
  const ReminderState({
    this.isEnabled = true,
    this.time = const TimeOfDay(hour: 22, minute: 0),
  });

  final bool isEnabled;
  final TimeOfDay time;

  ReminderState copyWith({bool? isEnabled, TimeOfDay? time}) {
    return ReminderState(
      isEnabled: isEnabled ?? this.isEnabled,
      time: time ?? this.time,
    );
  }

  @override
  List<Object?> get props => [isEnabled, time];
}
