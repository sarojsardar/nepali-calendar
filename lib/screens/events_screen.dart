import 'package:flutter/material.dart';
import 'package:nepali_utils/nepali_utils.dart';

import '../models/nepali_date_model.dart';

class EventsScreen extends StatefulWidget {
  @override
  _EventsScreenState createState() => _EventsScreenState();
}

class _EventsScreenState extends State<EventsScreen> {
  List<Event> events = [];

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'मेरा घटनाहरू',
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  fontWeight: FontWeight.bold,
                ),
              ),
              FloatingActionButton(
                mini: true,
                onPressed: _showAddEventDialog,
                child: const Icon(Icons.add),
              ),
            ],
          ),
          const SizedBox(height: 24),
          
          if (events.isEmpty)
            Expanded(
              child: Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.event_note,
                      size: 64,
                      color: Colors.grey[400],
                    ),
                    const SizedBox(height: 16),
                    Text(
                      'कुनै घटना छैन',
                      style: TextStyle(
                        fontSize: 18,
                        color: Colors.grey[600],
                      ),
                    ),
                    const SizedBox(height: 8),
                    Text(
                      'नयाँ घटना थप्न + बटन थिच्नुहोस्',
                      style: TextStyle(
                        color: Colors.grey[500],
                      ),
                    ),
                  ],
                ),
              ),
            )
          else
            Expanded(
              child: ListView.builder(
                itemCount: events.length,
                itemBuilder: (context, index) {
                  final event = events[index];
                  return _buildEventCard(event);
                },
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildEventCard(Event event) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        leading: CircleAvatar(
          backgroundColor: _getColorFromEnum(event.color),
          child: const Icon(Icons.event, color: Colors.white),
        ),
        title: Text(
          event.title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        subtitle: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(event.description),
            const SizedBox(height: 4),
            Text(
              'सिर्जना मिति: ${event.createdAt.day}/${event.createdAt.month}/${event.createdAt.year}',
              style: TextStyle(
                fontSize: 12,
                color: Colors.grey[600],
              ),
            ),
          ],
        ),
        trailing: PopupMenuButton(
          itemBuilder: (context) => [
            const PopupMenuItem(
              value: 'edit',
              child: Row(
                children: [
                  Icon(Icons.edit),
                  SizedBox(width: 8),
                  Text('सम्पादन गर्नुहोस्'),
                ],
              ),
            ),
            const PopupMenuItem(
              value: 'delete',
              child: Row(
                children: [
                  Icon(Icons.delete, color: Colors.red),
                  SizedBox(width: 8),
                  Text('मेटाउनुहोस्', style: TextStyle(color: Colors.red)),
                ],
              ),
            ),
          ],
          onSelected: (value) {
            if (value == 'edit') {
              _showEditEventDialog(event);
            } else if (value == 'delete') {
              _deleteEvent(event);
            }
          },
        ),
      ),
    );
  }

  void _showAddEventDialog() {
    final titleController = TextEditingController();
    final descriptionController = TextEditingController();
    Color selectedColor = Color.red;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('नयाँ घटना थप्नुहोस्'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'घटनाको नाम',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'विवरण',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('रंग: '),
                const SizedBox(width: 8),
                ...Color.values.map((color) => GestureDetector(
                  onTap: () {
                    selectedColor = color;
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: _getColorFromEnum(color),
                      shape: BoxShape.circle,
                      border: selectedColor == color
                          ? Border.all(color: Colors.black, width: 2)
                          : null,
                    ),
                  ),
                )).toList(),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('रद्द गर्नुहोस्'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                _addEvent(
                  titleController.text,
                  descriptionController.text,
                  selectedColor,
                );
                Navigator.pop(context);
              }
            },
            child: const Text('थप्नुहोस्'),
          ),
        ],
      ),
    );
  }

  void _showEditEventDialog(Event event) {
    final titleController = TextEditingController(text: event.title);
    final descriptionController = TextEditingController(text: event.description);
    Color selectedColor = event.color;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('घटना सम्पादन गर्नुहोस्'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: titleController,
              decoration: const InputDecoration(
                labelText: 'घटनाको नाम',
                border: OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: descriptionController,
              decoration: const InputDecoration(
                labelText: 'विवरण',
                border: OutlineInputBorder(),
              ),
              maxLines: 3,
            ),
            const SizedBox(height: 16),
            Row(
              children: [
                const Text('रंग: '),
                const SizedBox(width: 8),
                ...Color.values.map((color) => GestureDetector(
                  onTap: () {
                    selectedColor = color;
                  },
                  child: Container(
                    margin: const EdgeInsets.only(right: 8),
                    width: 30,
                    height: 30,
                    decoration: BoxDecoration(
                      color: _getColorFromEnum(color),
                      shape: BoxShape.circle,
                      border: selectedColor == color
                          ? Border.all(color: Colors.black, width: 2)
                          : null,
                    ),
                  ),
                )).toList(),
              ],
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('रद्द गर्नुहोस्'),
          ),
          ElevatedButton(
            onPressed: () {
              if (titleController.text.isNotEmpty) {
                _editEvent(
                  event,
                  titleController.text,
                  descriptionController.text,
                  selectedColor,
                );
                Navigator.pop(context);
              }
            },
            child: const Text('अपडेट गर्नुहोस्'),
          ),
        ],
      ),
    );
  }

  void _addEvent(String title, String description, Color color) {
    setState(() {
      events.add(Event(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        title: title,
        description: description,
        createdAt: DateTime.now(),
        color: color,
      ));
    });
  }

  void _editEvent(Event event, String title, String description, Color color) {
    setState(() {
      final index = events.indexWhere((e) => e.id == event.id);
      if (index != -1) {
        events[index] = Event(
          id: event.id,
          title: title,
          description: description,
          createdAt: event.createdAt,
          color: color,
        );
      }
    });
  }

  void _deleteEvent(Event event) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('घटना मेटाउनुहोस्'),
        content: Text('के तपाईं "${event.title}" घटना मेटाउन चाहनुहुन्छ?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('रद्द गर्नुहोस्'),
          ),
          ElevatedButton(
            onPressed: () {
              setState(() {
                events.removeWhere((e) => e.id == event.id);
              });
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
            child: const Text('मेटाउनुहोस्'),
          ),
        ],
      ),
    );
  }

  MaterialColor _getColorFromEnum(Color color) {
    switch (color) {
      case Color.red:
        return Colors.red;
      case Color.blue:
        return Colors.blue;
      case Color.green:
        return Colors.green;
      case Color.orange:
        return Colors.orange;
      case Color.purple:
        return Colors.purple;
    }
  }
}