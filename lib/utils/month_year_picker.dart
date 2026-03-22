import 'package:flutter/material.dart';

class _ExpiryPickerContent extends StatefulWidget {
  final int initialMonth;
  final int initialYear;

  const _ExpiryPickerContent({
    required this.initialMonth,
    required this.initialYear,
  });

  @override
  State<_ExpiryPickerContent> createState() => _ExpiryPickerContentState();
}

class _ExpiryPickerContentState extends State<_ExpiryPickerContent> {
  late int selectedMonth;
  late int selectedYear;

  late int startYear;
  late int endYear;

  final months = const [
    "January",
    "February",
    "March",
    "April",
    "May",
    "June",
    "July",
    "August",
    "September",
    "October",
    "November",
    "December",
  ];

  @override
  void initState() {
    super.initState();

    selectedMonth = widget.initialMonth;
    selectedYear = widget.initialYear;

    final currentYear = DateTime.now().year;
    startYear = currentYear - 15;
    endYear = currentYear + 15;
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _buildHeader(),
          const SizedBox(height: 10),
          Padding(
            padding: const EdgeInsets.all(15),
            child: Column(
              children: [
                _buildMonthGrid(),
                const SizedBox(height: 20),
                _buildYearDropdown(),
                const SizedBox(height: 24),
                _buildConfirmButton(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        borderRadius: const BorderRadius.vertical(top: Radius.circular(20)),
        color: Theme.of(context).primaryColor,
      ),
      child: Column(
        children: [
          const Text(
            "Select Expiry Date",
            style: TextStyle(color: Colors.white70),
          ),
          const SizedBox(height: 5),
          AnimatedSwitcher(
            duration: const Duration(milliseconds: 200),
            child: Text(
              "${months[selectedMonth - 1]} $selectedYear",
              key: ValueKey("$selectedMonth-$selectedYear"),
              style: const TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.white,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildMonthGrid() {
    return GridView.builder(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      itemCount: 12,
      gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
        crossAxisCount: 4,
        mainAxisSpacing: 10,
        crossAxisSpacing: 10,
        childAspectRatio: 2,
      ),
      itemBuilder: (_, index) {
        final isSelected = selectedMonth == index + 1;

        return GestureDetector(
          onTap: () {
            setState(() => selectedMonth = index + 1);
          },
          child: Container(
            alignment: Alignment.center,
            decoration: BoxDecoration(
              color: isSelected
                  ? Theme.of(context).primaryColor
                  : Colors.grey[200],
              borderRadius: BorderRadius.circular(10),
            ),
            child: Text(
              months[index].substring(0, 3),
              style: TextStyle(
                color: isSelected ? Colors.white : Colors.black,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildYearDropdown() {
    return DropdownButtonFormField<int>(
      value: selectedYear,
      items: List.generate(endYear - startYear + 1, (i) {
        final year = startYear + i;
        return DropdownMenuItem(value: year, child: Text(year.toString()));
      }),
      onChanged: (val) {
        if (val != null) {
          setState(() => selectedYear = val);
        }
      },
      decoration: const InputDecoration(
        labelText: "Year",
        border: OutlineInputBorder(),
      ),
    );
  }

  Widget _buildConfirmButton() {
    return SizedBox(
      width: double.infinity,
      child: ElevatedButton(
        onPressed: () {
          Navigator.pop(
            context,
            "${selectedMonth.toString().padLeft(2, '0')}/${selectedYear.toString().substring(2)}",
          );
        },
        child: const Text("Confirm"),
      ),
    );
  }
}

Future<String?> showExpiryPicker(
  BuildContext context,
  String expiryDate,
) async {
  final parsed = _parseInitialDate(expiryDate);

  return showModalBottomSheet<String>(
    context: context,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => _ExpiryPickerContent(
      initialMonth: parsed.month,
      initialYear: parsed.year,
    ),
  );
}

class _ParsedDate {
  final int month;
  final int year;

  _ParsedDate(this.month, this.year);
}

_ParsedDate _parseInitialDate(String expiryDate) {
  final parts = expiryDate.split('/');

  int month = int.tryParse(parts.first) ?? DateTime.now().month;
  int year = 2000 + (int.tryParse(parts.last) ?? DateTime.now().year % 100);

  final currentYear = DateTime.now().year;
  final startYear = currentYear - 15;
  final endYear = currentYear + 15;

  if (year < startYear || year > endYear) {
    year = currentYear;
  }

  return _ParsedDate(month, year);
}
