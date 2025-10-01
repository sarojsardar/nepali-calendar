import 'package:equatable/equatable.dart';
import 'package:nepali_utils/nepali_utils.dart';

class NepaliDateModel extends Equatable {
  final int year;
  final int month;
  final int day;
  final String monthName;
  final String dayName;
  final bool isToday;
  final List<Festival> festivals;
  final List<Event> events;

  const NepaliDateModel({
    required this.year,
    required this.month,
    required this.day,
    required this.monthName,
    required this.dayName,
    this.isToday = false,
    this.festivals = const [],
    this.events = const [],
  });

  factory NepaliDateModel.fromNepaliDateTime(NepaliDateTime nepaliDate) {
    return NepaliDateModel(
      year: nepaliDate.year,
      month: nepaliDate.month,
      day: nepaliDate.day,
      monthName: nepaliDate.monthName,
      dayName: nepaliDate.weekday.name,
      isToday: nepaliDate.isToday,
    );
  }

  @override
  List<Object?> get props => [year, month, day, monthName, dayName, isToday, festivals, events];
}

class Festival extends Equatable {
  final String name;
  final String description;
  final bool isPublicHoliday;

  const Festival({
    required this.name,
    required this.description,
    this.isPublicHoliday = false,
  });

  @override
  List<Object?> get props => [name, description, isPublicHoliday];
}

class Event extends Equatable {
  final String id;
  final String title;
  final String description;
  final DateTime createdAt;
  final Color color;

  const Event({
    required this.id,
    required this.title,
    required this.description,
    required this.createdAt,
    required this.color,
  });

  @override
  List<Object?> get props => [id, title, description, createdAt, color];
}

enum Color { red, blue, green, orange, purple }