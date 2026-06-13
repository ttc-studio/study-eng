import 'package:flutter/material.dart';
class StudyResultScreen extends StatelessWidget {
  final int knownCount;
  final int unknownCount;
  const StudyResultScreen({super.key, required this.knownCount, required this.unknownCount});
  @override
  Widget build(BuildContext context) => Scaffold(body: Center(child: Text('결과: $knownCount / ${knownCount + unknownCount}')));
}
