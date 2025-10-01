import 'package:flutter/material.dart';
import 'package:nepali_utils/nepali_utils.dart';

import '../widgets/calendar_widget.dart';
import '../widgets/today_info_widget.dart';
import '../widgets/festivals_widget.dart';
import '../utils/nepali_festivals.dart';
import 'date_converter_screen.dart';
import 'events_screen.dart';

class HomeScreen extends StatefulWidget {
  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  NepaliDateTime selectedDate = NepaliDateTime.now();
  int _currentIndex = 0;

  final List<Widget> _screens = [];

  @override
  void initState() {
    super.initState();
    _screens.addAll([
      _buildCalendarTab(),
      DateConverterScreen(),
      EventsScreen(),
    ]);
  }

  Widget _buildCalendarTab() {
    return SingleChildScrollView(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TodayInfoWidget(),
          const SizedBox(height: 16),
          CalendarWidget(
            selectedDate: selectedDate,
            onDateSelected: (date) {
              setState(() {
                selectedDate = date;
              });
            },
          ),
          const SizedBox(height: 16),
          FestivalsWidget(selectedDate: selectedDate),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('नेपाली पात्रो'),
        actions: [
          IconButton(
            icon: const Icon(Icons.today),
            onPressed: () {
              setState(() {
                selectedDate = NepaliDateTime.now();
              });
            },
          ),
        ],
      ),
      body: IndexedStack(
        index: _currentIndex,
        children: _screens,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.calendar_month),
            label: 'पात्रो',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.swap_horiz),
            label: 'मिति रूपान्तरण',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.event),
            label: 'घटनाहरू',
          ),
        ],
      ),
    );
  }
}