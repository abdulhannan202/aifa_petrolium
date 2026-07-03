import 'package:fbrinvoices/Views/Dashboard/widgets/colorswidget.dart';
import 'package:flutter/material.dart';

class ChartPeriodToggle extends StatefulWidget {
  const ChartPeriodToggle({super.key});

  @override
  State<ChartPeriodToggle> createState() => _ChartPeriodToggleState();
}

class _ChartPeriodToggleState extends State<ChartPeriodToggle> {
  String selectedValue = '7D';

  final List<String> periods = ['7D', '30D', '3M'];

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 42,
      padding: const EdgeInsets.symmetric(horizontal: 12),
      decoration: BoxDecoration(
        color: const Color(0xffF3F4F6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: DropdownButtonHideUnderline(
        child: DropdownButton<String>(
          value: selectedValue,
          icon: const Icon(
            Icons.keyboard_arrow_down_rounded,
            color: DashboardColors.textGrey,
          ),
          borderRadius: BorderRadius.circular(14),
          dropdownColor: Colors.white,
          style: const TextStyle(
            color: DashboardColors.textDark,
            fontSize: 13,
            fontWeight: FontWeight.w700,
          ),
          items: periods.map((String value) {
            return DropdownMenuItem<String>(
              value: value,
              child: Text(
                value,
                style: const TextStyle(
                  color: DashboardColors.textDark,
                  fontSize: 13,
                  fontWeight: FontWeight.w700,
                ),
              ),
            );
          }).toList(),
          onChanged: (String? value) {
            setState(() {
              selectedValue = value!;
            });
          },
        ),
      ),
    );
  }
}