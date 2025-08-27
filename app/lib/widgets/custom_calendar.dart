import 'package:flutter/material.dart';

class CustomCalendarPicker extends StatefulWidget {
  final DateTime initialDate;
  final void Function(DateTime) onDateSelected;

  const CustomCalendarPicker({
    super.key,
    required this.initialDate,
    required this.onDateSelected,
  });

  @override
  State<CustomCalendarPicker> createState() => _CustomCalendarPickerState();
}

class _CustomCalendarPickerState extends State<CustomCalendarPicker> {
  late int selectedYear;
  late int selectedMonth;
  late DateTime selectedDate;

  @override
  void initState() {
    super.initState();
    selectedYear = widget.initialDate.year;
    selectedMonth = widget.initialDate.month;
    selectedDate = widget.initialDate;
  }

  List<Widget> buildCalendarDays(int year, int month) {
    List<Widget> dayWidgets = [];

    DateTime firstDayOfMonth = DateTime(year, month, 1);
    int weekdayOffset = firstDayOfMonth.weekday % 7; // Sun = 0

    int daysInMonth = DateTime(year, month + 1, 0).day;

    // Add empty slots for offset
    for (int i = 0; i < weekdayOffset; i++) {
      dayWidgets.add(Container());
    }

    for (int day = 1; day <= daysInMonth; day++) {
      DateTime current = DateTime(year, month, day);
      dayWidgets.add(
        GestureDetector(
          onTap: () {
            setState(() {
              selectedDate = current;
            });
            widget.onDateSelected(current);
          },
          child: Container(
            alignment: Alignment.center,
            margin: const EdgeInsets.all(2),
            decoration: BoxDecoration(
              color: selectedDate.day == day &&
                      selectedDate.month == month &&
                      selectedDate.year == year
                  ? Colors.blue
                  : Colors.transparent,
              borderRadius: BorderRadius.circular(6),
            ),
            child: Text(
              day.toString(),
              style: TextStyle(
                color: selectedDate.day == day &&
                        selectedDate.month == month &&
                        selectedDate.year == year
                    ? Colors.white
                    : Colors.black,
              ),
            ),
          ),
        ),
      );
    }

    return dayWidgets;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        // Month & Year Dropdowns
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            DropdownButton<int>(
              value: selectedMonth,
              items: List.generate(12, (i) => i + 1)
                  .map((m) => DropdownMenuItem(
                        value: m,
                        child: Text(
                          [
                            'Jan','Feb','Mar','Apr','May','Jun',
                            'Jul','Aug','Sep','Oct','Nov','Dec'
                          ][m - 1],
                        ),
                      ))
                  .toList(),
              onChanged: (m) {
                if (m != null) {
                  setState(() {
                    selectedMonth = m;
                  });
                }
              },
            ),
            DropdownButton<int>(
              value: selectedYear,
              items: List.generate(
                      DateTime.now().year - 1899, (i) => DateTime.now().year - i)
                  .map((y) => DropdownMenuItem(
                        value: y,
                        child: Text(y.toString()),
                      ))
                  .toList(),
              onChanged: (y) {
                if (y != null) {
                  setState(() {
                    selectedYear = y;
                  });
                }
              },
            ),
          ],
        ),
        const SizedBox(height: 8),
        // Weekday Headers
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: ['Sun','Mon','Tue','Wed','Thu','Fri','Sat']
              .map((d) => Expanded(child: Center(child: Text(d))))
              .toList(),
        ),
        const SizedBox(height: 4),
        // Calendar Grid
        Expanded(
          child: GridView.count(
            crossAxisCount: 7,
            children: buildCalendarDays(selectedYear, selectedMonth),
          ),
        ),
      ],
    );
  }
}