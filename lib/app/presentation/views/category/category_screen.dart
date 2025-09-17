import 'package:flutter/material.dart';

class CategoryScreen extends StatefulWidget {
  final String categoryName;
  const CategoryScreen({super.key, required this.categoryName});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  final List<Map<String, String>> _allBarsAndPubs = [
    {'name': 'Bar do Zé', 'address': 'Rua das Flores, 123'},
    {'name': 'Pub Inglês', 'address': 'Avenida Principal, 456'},
    {'name': 'Boteco da Esquina', 'address': 'Travessa dos Amigos, 789'},
    {'name': 'Bar da Cerveja Gelada', 'address': 'Rua da Matriz, 101'},
    {'name': 'Boteco do Samba', 'address': 'Rua do Samba, 303'},
  ];

  List<Map<String, String>> _filteredBarsAndPubs = [];

  final TextEditingController _searchController = TextEditingController();

  @override
  void initState() {
    super.initState();
    _filteredBarsAndPubs = _allBarsAndPubs;
    _searchController.addListener(_filterBarsAndPubs);
  }

  void _filterBarsAndPubs() {
    final query = _searchController.text.toLowerCase();
    setState(() {
      _filteredBarsAndPubs = _allBarsAndPubs.where((bar) {
        final name = bar['name']!.toLowerCase();
        final address = bar['address']!.toLowerCase();
        return name.contains(query) || address.contains(query);
      }).toList();
    });
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.categoryName)),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            TextField(
              controller: _searchController,
              decoration: InputDecoration(
                labelText: 'Buscar bares e pubs',
                prefixIcon: const Icon(Icons.search),
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(8.0),
                ),
              ),
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: ListView.builder(
                itemCount: _filteredBarsAndPubs.length,
                itemBuilder: (context, index) {
                  final bar = _filteredBarsAndPubs[index];
                  return Card(
                    margin: const EdgeInsets.symmetric(vertical: 8.0),
                    child: ListTile(
                      title: Text(bar['name']!),
                      subtitle: Text(bar['address']!),
                      leading: const Icon(Icons.local_bar),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
    );
  }
}
