import 'package:flutter/material.dart';
import '../search_widget/blood_widgets.dart';
// import '../widgets/blood_widgets.dart';
import 'blood_search_screen.dart';
import 'search_results_screen.dart';
import 'tag_results_screen.dart';

class SearchHomeScreen extends StatelessWidget {
  const SearchHomeScreen({super.key});

  void openGroup(BuildContext context, String group) {
    Navigator.push(context, MaterialPageRoute(builder: (_) => BloodSearchScreen(group: group)));
  }

  @override
  Widget build(BuildContext context) {
    final groups = ['A+', 'A-', 'B+', 'B-', 'AB+', 'AB-', 'O+', 'O-'];
    return Scaffold(
      appBar: AppBar(
          title: const Text('Search', style: TextStyle(fontSize: 14)),
          centerTitle: true, automaticallyImplyLeading: false, toolbarHeight: 55),
      body:
        ListView(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 16),
            children: [
        SearchField(hint: 'Search Blood', onSubmitted: (v) {
          if (v.trim().isNotEmpty) Navigator.push(context, MaterialPageRoute(builder: (_) => SearchResultsScreen(query: v.trim())));
        }),
        const SizedBox(height: 17),
        const ScreenTitle('Blood Group'),
        GridView.builder(
          shrinkWrap: true, physics: const NeverScrollableScrollPhysics(),
          itemCount: groups.length, gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 4, mainAxisSpacing: 8, crossAxisSpacing: 8, mainAxisExtent: 35),
          itemBuilder: (_, i) => BloodGroupButton(group: groups[i], onTap: () => openGroup(context, groups[i])),
        ),
        const SizedBox(height: 12),
        const ScreenTitle('Best Tags'),
        Wrap(spacing: 7, runSpacing: 7, children: ['#Baby', '#Oldman', '#Urgents'].map((tag) => ActionChip(
          label: Text(tag, style: const TextStyle(color: bloodRed, fontSize: 10)),
          backgroundColor: const Color(0xFFFFF0F1),
          side: BorderSide.none,
          visualDensity: VisualDensity.compact,
          onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => TagResultsScreen(tag: tag))),
        )).toList()),
        const SizedBox(height: 12),
        const ScreenTitle('Recent Blood Request'),
        RequestCard(title: 'Emergency B+ Blood Need for oldman', onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => const TagResultsScreen(tag: '#Oldman')))),
        RequestCard(title: 'Blood Needed for oldman (B+)'),
        const SizedBox(height: 2),
        const ScreenTitle('Recent Blood Donor'),
        const RequestCard(title: 'Cameron Williamson', phone: true),
      ]),
      bottomNavigationBar: BottomNav(selectedIndex: 1, onTap: (i) {
        if (i == 1) return;
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(i == 0 ? 'Home screen' : 'More options')));
      }),
    );
  }
}
