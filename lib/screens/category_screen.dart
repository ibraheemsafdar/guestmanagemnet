//screens/category_screen
import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/category_provider.dart';
import '../models/guest_entry.dart';
import '../widgets/guest_card.dart';
import 'add_guest_screen.dart';

class CategoryScreen extends StatefulWidget {
  final String categoryId;
  const CategoryScreen({super.key, required this.categoryId});

  @override
  State<CategoryScreen> createState() => _CategoryScreenState();
}

class _CategoryScreenState extends State<CategoryScreen> {
  String searchQuery = '';
  bool sortAscending = true;

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);
    final category = categoryProvider.categories
        .firstWhere((c) => c.id == widget.categoryId);

    // Filter guests by search query
    List filteredGuests = category.guests.where((guest) {
      return guest.familyName.toLowerCase().contains(searchQuery.toLowerCase());
    }).toList();

    // Sort guests by totalPeople
    filteredGuests.sort((a, b) => sortAscending
        ? a.totalPeople.compareTo(b.totalPeople)
        : b.totalPeople.compareTo(a.totalPeople));

    return Scaffold(
      appBar: AppBar(
        title: Text(category.name),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        actions: [
          IconButton(
            icon: Icon(sortAscending ? Icons.arrow_downward : Icons.arrow_upward),
            onPressed: () {
              setState(() {
                sortAscending = !sortAscending;
              });
            },
          ),
        ],
      ),
      body: Column(
        children: [
          // Rounded & colored search bar
          Padding(
            padding: const EdgeInsets.all(12),
            child: TextField(
              decoration: InputDecoration(
                hintText: 'Search guests by family name',
                prefixIcon: const Icon(Icons.search, color: Colors.white),
                filled: true,
                fillColor: Colors.deepPurple.shade300,
                border: OutlineInputBorder(
                  borderRadius: BorderRadius.circular(30),
                  borderSide: BorderSide.none,
                ),
                contentPadding: const EdgeInsets.symmetric(vertical: 0, horizontal: 20),
              ),
              style: const TextStyle(color: Colors.white),
              onChanged: (value) {
                setState(() {
                  searchQuery = value;
                });
              },
            ),
          ),

          // Category totals card
          Padding(
            padding: const EdgeInsets.all(12),
            child: Card(
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
              elevation: 6,
              shadowColor: Colors.deepPurple.shade100,
              color: Colors.deepPurple.shade50,
              child: ListTile(
                title: const Text('Category Totals',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                subtitle: Text(
                  'Total Guests: ${category.totalGuests}  |  Dinner Cost: ${category.totalExpense}',
                  style: const TextStyle(fontSize: 14),
                ),
              ),
            ),
          ),

          // Guest list
          Expanded(
            child: filteredGuests.isEmpty
                ? const Center(child: Text('No guests found.'))
                : ListView.builder(
              padding: const EdgeInsets.all(12),
              itemCount: filteredGuests.length,
              itemBuilder: (context, index) {
                final guest = filteredGuests[index];
                return GuestCard(
                  guest: guest,
                  onEdit: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => AddGuestScreen(
                          categoryId: widget.categoryId,
                          guest: guest,
                        ),
                      ),
                    );
                  },
                  onDelete: () {
                    categoryProvider.deleteGuest(widget.categoryId, guest.id);
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: Text('${guest.familyName} deleted'),
                        action: SnackBarAction(
                          label: 'Undo',
                          onPressed: () {
                            categoryProvider.addGuest(widget.categoryId, guest);
                          },
                        ),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),

      // Gradient FAB
      floatingActionButton: Container(
        width: 60,
        height: 60,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          gradient: const LinearGradient(
            colors: [Colors.deepPurple, Colors.pink],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: Colors.deepPurple.withOpacity(0.4),
              spreadRadius: 4,
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: FloatingActionButton(
          elevation: 0,
          backgroundColor: Colors.transparent,
          onPressed: () {
            Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => AddGuestScreen(categoryId: widget.categoryId),
              ),
            );
          },
          child: const Icon(Icons.add, size: 32),
        ),
      ),
    );
  }
}
