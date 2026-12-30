import 'package:flutter/material.dart';

import '../constants/app_colors.dart';
import '../widgets/calculator_button.dart';

class CalculatorScreen extends StatelessWidget {
  const CalculatorScreen({super.key});

  static const List<List<String>> buttonRows = [
    ['AC', 'DEL', '%', '÷'],
    ['7', '8', '9', '×'],
    ['4', '5', '6', '−'],
    ['1', '2', '3', '+'],
    ['00', '0', '.', '='],
  ];

  Color getButtonColor(String label) {
    if (['÷', '×', '−', '+', '='].contains(label)) {
      return AppColors.operator;
    }

    if (['AC', 'DEL', '%'].contains(label)) {
      return AppColors.action;
    }

    return AppColors.number;
  }

  void handleButtonPress(String label) {
    debugPrint('Press: $label');
  }

  Widget buildButtonRow(List<String> labels) {
    return Row(
      children: labels.map((label) {
        return Expanded(
          child: CalculatorButton(
            label: label,
            backgroundColor: getButtonColor(label),
            onPressed: () => handleButtonPress(label)
          )
        );
      }).toList(),
    );
  }

  // pending
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      appBar: AppBar(
        title: const Text('Calculator'),
        backgroundColor: AppColors.background,
        foregroundColor: AppColors.text,
        elevation: 0,
      ),
      body: SafeArea(
        child: Padding(
          padding: EdgeInsets.all(16),
          child: LayoutBuilder(
            builder: (context, constraints) {
              final keypadWidth = constraints.maxHeight * 0.65;

              return Center(
                child: ConstrainedBox(
                  constraints: BoxConstraints(
                    maxWidth: keypadWidth
                  ),
                  child: Column(
                    children: [
                      Expanded(
                        child: Container(
                          alignment: Alignment.bottomRight,
                          padding: EdgeInsets.all(16),
                          child: const FittedBox(
                            fit: BoxFit.scaleDown,
                            child: Text(
                              '0',
                              style: TextStyle(
                                fontSize: 64,
                                color: AppColors.text,
                                fontWeight: FontWeight.w300
                              ),
                            ),
                          ),
                        )
                      ),

                      const SizedBox(height: 16),

                      ...buttonRows.map((row) {
                        return buildButtonRow(row);
                      }),
                    ],
                  ),
                ),
              );
            }
          ),
        )
      ),
    );
  }
}

