import 'package:flutter/material.dart';
import 'package:nepali_utils/nepali_utils.dart';
import 'package:table_calendar/table_calendar.dart';

import '../utils/nepali_festivals.dart';

class CalendarWidget extends StatefulWidget {
  final NepaliDateTime selectedDate;
  final Function(NepaliDateTime) onDateSelected;

  const CalendarWidget({
    Key? key,
    required this.selectedDate,
    required this.onDateSelected,
  }) : super(key: key);

  @override
  _CalendarWidgetState createState() => _CalendarWidgetState();
}

class _CalendarWidgetState extends State<CalendarWidget> {
  late PageController _pageController;
  late NepaliDateTime _focusedDate;

  @override
  void initState() {
    super.initState();
    _focusedDate = widget.selectedDate;
    _pageController = PageController();
  }

  @override
  Widget build(BuildContext context) {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            _buildHeader(),
            const SizedBox(height: 16),
            _buildWeekDaysHeader(),
            const SizedBox(height: 8),
            _buildCalendarGrid(),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        IconButton(
          onPressed: () {
            setState(() {
              _focusedDate = NepaliDateTime(_focusedDate.year, _focusedDate.month - 1);
            });
          },
          icon: const Icon(Icons.chevron_left),
        ),
        Text(
          '${_focusedDate.monthName} ${NepaliUnicode.convert(_focusedDate.year.toString())}',
          style: Theme.of(context).textTheme.headlineSmall,
        ),
        IconButton(
          onPressed: () {
            setState(() {
              _focusedDate = NepaliDateTime(_focusedDate.year, _focusedDate.month + 1);
            });
          },
          icon: const Icon(Icons.chevron_right),
        ),
      ],
    );
  }

  Widget _buildWeekDaysHeader() {
    const weekDays = ['आइत', 'सोम', 'मंगल', 'बुध', 'बिहि', 'शुक्र', 'शनि'];
    
    return Row(
      children: weekDays.map((day) => Expanded(
        child: Center(
          child: Text(
            day,
            style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.grey[600],
            ),
          ),
        ),
      )).toList(),
    );
  }

  Widget _buildCalendarGrid() {
    final daysInMonth = NepaliDateTime(_focusedDate.year, _focusedDate.month + 1, 0).day;
    final firstDayWeekday = NepaliDateTime(_focusedDate.year, _focusedDate.month, 1).weekday;
    
    List<Widget> dayWidgets = [];
    
    // Add empty cells for days before the first day of month
    for (int i = 0; i < firstDayWeekday; i++) {
      dayWidgets.add(Container());
    }
    
    // Add day cells
    for (int day = 1; day <= daysInMonth; day++) {
      final date = NepaliDateTime(_focusedDate.year, _focusedDate.month, day);
      final isSelected = date.year == widget.selectedDate.year &&
          date.month == widget.selectedDate.month &&
          date.day == widget.selectedDate.day;
      final isToday = date.isToday;
      final hasFestival = NepaliFestivals.getFestivals(date.month, date.day).isNotEmpty;
      final hasHoliday = NepaliFestivals.hasPublicHoliday(date.month, date.day);
      
      dayWidgets.add(
        GestureDetector(
          onTap: () => widget.onDateSelected(date),
          child: Container(
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : isToday
                      ? Theme.of(context).primaryColor.withOpacity(0.3)
                      : hasHoliday
                          ? Colors.red.withOpacity(0.1)
                          : hasFestival
                              ? Colors.orange.withOpacity(0.1)
                              : null,
              borderRadius: BorderRadius.circular(8),
              border: isToday
                  ? Border.all(color: Theme.of(context).primaryColor, width: 2)
                  : null,
            ),
            child: Center(
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    NepaliUnicode.convert(day.toString()),
                    style: TextStyle(
                      color: isSelected
                          ? Colors.white
                          : hasHoliday
                              ? Colors.red
                              : null,
                      fontWeight: isSelected || isToday ? FontWeight.bold : null,
                    ),
                  ),
                  if (hasFestival)
                    Container(
                      width: 4,
                      height: 4,
                      decoration: BoxDecoration(
                        color: hasHoliday ? Colors.red : Colors.orange,
                        shape: BoxShape.circle,
                      ),
                    ),
                ],
              ),
            ),
          ),
        ),
      );
    }
    
    return GridView.count(
      crossAxisCount: 7,
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      children: dayWidgets,
    );
  }
}