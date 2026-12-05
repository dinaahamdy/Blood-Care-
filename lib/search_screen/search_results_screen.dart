import 'package:flutter/material.dart';

import '../search_widget/blood_widgets.dart';
// import '../widgets/blood_widgets.dart';

class SearchResultsScreen extends StatelessWidget {
  final String query;
  const SearchResultsScreen({super.key, this.query = 'B+ Blood'});

  @override
  Widget build(BuildContext context) {
    final noResults = query.toUpperCase().contains('B++');
    return Scaffold(
      appBar: AppBar(title: const Text('Search', style: TextStyle(fontSize: 14)), centerTitle: true, automaticallyImplyLeading: false, toolbarHeight: 55),
      body: ListView(padding: const EdgeInsets.all(12), children: [
        SearchField(hint: query, onSubmitted: (v) => Navigator.pushReplacement(context, MaterialPageRoute(builder: (_) => SearchResultsScreen(query: v.trim())))),
        const SizedBox(height: 14),
        Text('Search Result for “$query”', style: const TextStyle(fontSize: 11)),
        const SizedBox(height: 12),
        if (noResults)
          const Padding(
            padding: EdgeInsets.only(top: 65),
            child: Column(children: [
              Icon(Icons.search_off_rounded, size: 75, color: Color(0xFFCAD0FF)),
              SizedBox(height: 16),
              Text('Sorry nothing found', style: TextStyle(fontSize: 12, color: Color(0xFF59627D))),
            ]),
          )
        else ...[
          const RequestCard(title: 'Emergency B+ Blood Needed'),
          const RequestCard(title: 'Emergency B+ Blood Needed'),
          const RequestCard(title: 'Emergency B+ Blood Needed'),
          const RequestCard(title: 'Cameron Williamson', phone: true),
        ],
      ]),
      bottomNavigationBar: BottomNav(selectedIndex: 1, onTap: (i) {
        if (i != 1) ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(i == 0 ? 'Home screen' : 'More options')));
      }),
    );
  }
}
