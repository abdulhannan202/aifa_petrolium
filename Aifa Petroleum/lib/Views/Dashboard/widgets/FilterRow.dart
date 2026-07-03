import 'package:fbrinvoices/Views/Dashboard/repo/repositry.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import '../../../Constraints/Constfonts.dart';

import 'colorswidget.dart';

class FilterRow extends StatefulWidget {
  final Function(int index, String value) onChanged;

  const FilterRow({
    super.key,
    required this.onChanged,
  });

  @override
  State<FilterRow> createState() => _FilterRowState();
}

class _FilterRowState extends State<FilterRow> {
  int _selected = 0;
  final List<String> _filters = DashboardRepository.filters();

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.start,
        children: List.generate(_filters.length, (i) {
          final bool sel = i == _selected;

          return GestureDetector(
            onTap: () async {
              if (_filters[i] == 'Custom Range') {

                final fromController = TextEditingController();
                final toController = TextEditingController();

                DateTime? fromDate;
                DateTime? toDate;

                String format(DateTime d) {
                  return "${d.year}-${d.month.toString().padLeft(2, '0')}-${d.day.toString().padLeft(2, '0')}";
                }

                final result = await showDialog<Map<String, DateTime>>(
                  context: context,
                  builder: (context) {
                    return StatefulBuilder(
                      builder: (context, setDialogState) {

                        Future<void> pickDate(bool isFrom) async {

                          final picked = await showDatePicker(
                            context: context,
                            firstDate: DateTime(2020),
                            lastDate: DateTime.now(),
                            initialDate: DateTime.now(),
                          );

                          if (picked != null) {

                            setDialogState(() {

                              if (isFrom) {
                                fromDate = picked;
                                fromController.text = format(picked);

                              } else {
                                toDate = picked;
                                toController.text = format(picked);
                              }
                            });
                          }
                        }

                        return Dialog(
                          shape: RoundedRectangleBorder(
                            borderRadius: BorderRadius.circular(28),
                          ),
                          child: Padding(
                            padding: const EdgeInsets.all(22),
                            child: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [

                                /// HEADER
                                Row(
                                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                                  children: [

                                    const Text(
                                      "Select Date Range",
                                      style: TextStyle(
                                        fontSize: 18,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),

                                    InkWell(
                                      onTap: () {
                                        Navigator.pop(context);
                                      },
                                      child: const Icon(Icons.close),
                                    ),
                                  ],
                                ),

                                const SizedBox(height: 24),

                                /// FROM DATE
                                TextField(
                                  controller: fromController,
                                  readOnly: true,
                                  onTap: () => pickDate(true),
                                  decoration: InputDecoration(
                                    labelText: "From Date",
                                    hintText: "Select start date",
                                    prefixIcon: const Icon(Icons.calendar_month),

                                    filled: true,
                                    fillColor: Colors.grey.shade100,

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 18),

                                /// TO DATE
                                TextField(
                                  controller: toController,
                                  readOnly: true,
                                  onTap: () => pickDate(false),
                                  decoration: InputDecoration(
                                    labelText: "To Date",
                                    hintText: "Select end date",
                                    prefixIcon: const Icon(Icons.calendar_today),

                                    filled: true,
                                    fillColor: Colors.grey.shade100,

                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(16),
                                      borderSide: BorderSide.none,
                                    ),
                                  ),
                                ),

                                const SizedBox(height: 28),

                                /// APPLY BUTTON
                                SizedBox(
                                  width: double.infinity,
                                  height: 52,
                                  child: ElevatedButton(
                                    style: ElevatedButton.styleFrom(
                                      backgroundColor: Colors.blue,
                                      elevation: 0,
                                      shape: RoundedRectangleBorder(
                                        borderRadius: BorderRadius.circular(16),
                                      ),
                                    ),

                                    onPressed: () {

                                      if (fromDate == null || toDate == null) {
                                        ScaffoldMessenger.of(context).showSnackBar(
                                          const SnackBar(
                                            content: Text("Please select both dates"),
                                          ),
                                        );
                                        return;
                                      }

                                      Navigator.pop(context, {
                                        "from": fromDate!,
                                        "to": toDate!,
                                      });
                                    },

                                    child: const Text(
                                      "Apply Filter",
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                        );
                      },
                    );
                  },
                );

                if (result != null) {

                  setState(() => _selected = i);

                  widget.onChanged(
                    i,
                    "Custom Range|${format(result["from"]!)}|${format(result["to"]!)}",
                  );
                }

              } else {

                setState(() => _selected = i);

                widget.onChanged(i, _filters[i]);
              }
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsets.only(right: i < _filters.length - 1 ? 10 : 0),
              padding: const EdgeInsets.symmetric(horizontal: 19, vertical: 6),
              decoration: BoxDecoration(
                color: sel
                    ? DashboardColors.filterSelected
                    : DashboardColors.white,
                borderRadius: BorderRadius.circular(30),
              ),
              child: Text(
                _filters[i],
                style: TextStyle(
                  color: sel ? Colors.white : DashboardColors.textDark,
                  fontWeight: FontWeight.w700,
                  fontSize: 10,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}