import 'package:flutter/material.dart';
import '../../global/tips_screen.dart';

class LayerTips extends StatelessWidget {
  const LayerTips({super.key});

  @override
  Widget build(BuildContext context) {
    return GlobalTips(title: 'Layer Tips', tips: tips, days: days, temperature: temperature);
  }
}

final tips = [
  'Tips💡',
  'Keep warm, dry, and draft-free.',
  'Gradually reduce temperature.',
  'Introduce low perches if possible.',
  'Begin adjusting lighting gradually.',
  'Increase space to avoid overcrowding.',
  'Ensure good ventilation.',
  'Adjust lighting (12-14 hours).',
  'Check for consistent growth.',
  'Prepare for pre-lay conditions.',
  'Monitor for health and behavior.',
  'Increase lighting gradually (14-16 hours).',
  'Birds are now approaching lay.'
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
