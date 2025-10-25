import 'package:flutter/material.dart';
import '../../global/tips_screen.dart';

class MisriTips extends StatelessWidget {
  const MisriTips({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalTips(title: 'Misri Tips', tips: tips, days: days, temperature: temperature);
  }
}
final tips = [
  'Tips💡',
  'Keep warm and dry, with clean water.',
  'Reduce temperature gradually.',
  'Introduce perches if space allows.',
  'Monitor health and ensure clean water.',
  'Provide adequate space and ventilation.',
  'Adjust lighting (10-12 hours).',
  'Ensure ample room to reduce stress.',
  'Check weight regularly.',
  'Start preparing for laying conditions.',
  'Adjust lighting to 14 hours gradually.',
  'Increase lighting to 15-16 hours.',
  'Birds are close to starting lay.'
];

final temperature = [
  'Temperature',
  '32-34°C',
  '30-32°C',
  '28-30°C',
  '26-28°C',
  '24-26°C',
  '22-24°C',
  '21-23°C',
  '20-22°C',
  '18-20°C',
  '18-20°C',
  '18-20°C',
  '18-20°C'
];

final days = [
  'Days',
  '1 - 7',
  '8 - 14',
  '15 - 21',
  '22 - 28',
  '29 - 35',
  '36 - 42',
  '43 - 49',
  '50 - 70',
  '71 - 84',
  '85 - 105',
  '106 - 126',
  '127 - 140'
];
