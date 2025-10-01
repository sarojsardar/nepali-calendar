import 'package:flutter/material.dart';
import 'package:nepali_utils/nepali_utils.dart';

class DateConverterScreen extends StatefulWidget {
  @override
  _DateConverterScreenState createState() => _DateConverterScreenState();
}

class _DateConverterScreenState extends State<DateConverterScreen> {
  DateTime selectedEnglishDate = DateTime.now();
  NepaliDateTime selectedNepaliDate = NepaliDateTime.now();
  bool isNepaliToEnglish = true;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'मिति रूपान्तरण',
            style: Theme.of(context).textTheme.headlineMedium?.copyWith(
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 24),
          
          // Conversion Type Toggle
          Card(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                children: [
                  Text(
                    'रूपान्तरण प्रकार',
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  const SizedBox(height: 16),
                  Row(
                    children: [
                      Expanded(
                        child: RadioListTile<bool>(
                          title: const Text('नेपाली → अंग्रेजी'),
                          value: true,
                          groupValue: isNepaliToEnglish,
                          onChanged: (value) {
                            setState(() {
                              isNepaliToEnglish = value!;
                            });
                          },
                        ),
                      ),
                      Expanded(
                        child: RadioListTile<bool>(
                          title: const Text('अंग्रेजी → नेपाली'),
                          value: false,
                          groupValue: isNepaliToEnglish,
                          onChanged: (value) {
                            setState(() {
                              isNepaliToEnglish = value!;
                            });
                          },
                        ),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          
          const SizedBox(height: 16),
          
          if (isNepaliToEnglish) ...[
            _buildNepaliDatePicker(),
            const SizedBox(height: 16),
            _buildConvertedEnglishDate(),
          ] else ...[
            _buildEnglishDatePicker(),
            const SizedBox(height: 16),
            _buildConvertedNepaliDate(),
          ],
          
          const SizedBox(height: 24),
          _buildQuickConversions(),
        ],
      ),
    );
  }

  Widget _buildNepaliDatePicker() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'नेपाली मिति चयन गर्नुहोस्',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: Colors.blue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${selectedNepaliDate.monthName} ${NepaliUnicode.convert(selectedNepaliDate.day.toString())}, ${NepaliUnicode.convert(selectedNepaliDate.year.toString())}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _showNepaliDatePicker(),
                    child: const Text('परिवर्तन गर्नुहोस्'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildEnglishDatePicker() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'अंग्रेजी मिति चयन गर्नुहोस्',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.calendar_today, color: Colors.green),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${selectedEnglishDate.day} ${_getEnglishMonthName(selectedEnglishDate.month)} ${selectedEnglishDate.year}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                  TextButton(
                    onPressed: () => _showEnglishDatePicker(),
                    child: const Text('Change'),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConvertedEnglishDate() {
    final convertedDate = selectedNepaliDate.toDateTime();
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'रूपान्तरित अंग्रेजी मिति',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.green.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.green.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.transform, color: Colors.green),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${convertedDate.day} ${_getEnglishMonthName(convertedDate.month)} ${convertedDate.year}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildConvertedNepaliDate() {
    final convertedDate = selectedEnglishDate.toNepaliDateTime();
    
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'रूपान्तरित नेपाली मिति',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.blue.withOpacity(0.1),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.blue.withOpacity(0.3)),
              ),
              child: Row(
                children: [
                  Icon(Icons.transform, color: Colors.blue),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Text(
                      '${convertedDate.monthName} ${NepaliUnicode.convert(convertedDate.day.toString())}, ${NepaliUnicode.convert(convertedDate.year.toString())}',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickConversions() {
    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'द्रुत रूपान्तरण',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 16),
            Wrap(
              spacing: 8,
              runSpacing: 8,
              children: [
                _buildQuickButton('आज', () {
                  setState(() {
                    selectedNepaliDate = NepaliDateTime.now();
                    selectedEnglishDate = DateTime.now();
                  });
                }),
                _buildQuickButton('नयाँ वर्ष २०८१', () {
                  setState(() {
                    selectedNepaliDate = NepaliDateTime(2081, 1, 1);
                    selectedEnglishDate = selectedNepaliDate.toDateTime();
                  });
                }),
                _buildQuickButton('दशैं २०८१', () {
                  setState(() {
                    selectedNepaliDate = NepaliDateTime(2081, 6, 10);
                    selectedEnglishDate = selectedNepaliDate.toDateTime();
                  });
                }),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildQuickButton(String label, VoidCallback onPressed) {
    return ElevatedButton(
      onPressed: onPressed,
      child: Text(label),
    );
  }

  void _showNepaliDatePicker() {
    // Implement Nepali date picker dialog
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('नेपाली मिति चयन गर्नुहोस्'),
        content: const Text('Date picker implementation needed'),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('बन्द गर्नुहोस्'),
          ),
        ],
      ),
    );
  }

  void _showEnglishDatePicker() async {
    final date = await showDatePicker(
      context: context,
      initialDate: selectedEnglishDate,
      firstDate: DateTime(1900),
      lastDate: DateTime(2100),
    );
    
    if (date != null) {
      setState(() {
        selectedEnglishDate = date;
      });
    }
  }

  String _getEnglishMonthName(int month) {
    const months = [
      'January', 'February', 'March', 'April', 'May', 'June',
      'July', 'August', 'September', 'October', 'November', 'December'
    ];
    return months[month - 1];
  }
}