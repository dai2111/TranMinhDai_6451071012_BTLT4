import 'package:flutter/material.dart';

class IncomeSlider extends StatelessWidget {
  final double value;
  final ValueChanged<double> onChanged;
  final double min;
  final double max;
  final int divisions;

  const IncomeSlider({
    super.key,
    required this.value,
    required this.onChanged,
    this.min = 0,
    this.max = 30,
    this.divisions = 6,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          'Mức: ${value.toStringAsFixed(0)} tr VND',
          style: const TextStyle(
            fontSize: 13,
            fontWeight: FontWeight.w500,
            color: Colors.black54,
          ),
        ),
        const SizedBox(height: 4),
        SliderTheme(
          data: SliderTheme.of(context).copyWith(
            activeTrackColor: const Color(0xFF1A2E3B),
            inactiveTrackColor: Colors.grey.shade300,
            thumbColor: const Color(0xFF1A2E3B),
            overlayColor: const Color(0xFF1A2E3B).withOpacity(0.15),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 10),
            trackHeight: 4,
          ),
          child: Slider(
            value: value,
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
        // Labels dưới slider
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: List.generate(
              4,
                  (i) {
                final label = (min + i * (max / 3)).toStringAsFixed(0);
                return Text(
                  '$label\ntr VND',
                  textAlign: TextAlign.center,
                  style: const TextStyle(fontSize: 10, color: Colors.black54),
                );
              },
            ),
          ),
        ),
      ],
    );
  }
}