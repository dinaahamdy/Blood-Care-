import 'package:flutter/material.dart';
import '../search_widget/blood_widgets.dart';
// import '../widgets/blood_widgets.dart';

class TagResultsScreen extends StatelessWidget {
  final String tag;
  const TagResultsScreen({super.key, this.tag = '#Oldman'});

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(tag, style: const TextStyle(fontSize: 14)), centerTitle: true, leading: const BackButton(), toolbarHeight: 55),
    body: ListView(padding: const EdgeInsets.all(12), children: const [
      RequestCard(title: 'Emergency B+ Blood Need for oldman'),
      RequestCard(title: 'Blood Needed for oldman (B+)'),
    ]),
  );
}
