//screens/add_guest_screen

import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import 'package:uuid/uuid.dart';
import '../models/guest_entry.dart';
import '../providers/category_provider.dart';

class AddGuestScreen extends StatefulWidget {
  final String categoryId;
  final GuestEntry? guest; // null if adding new guest

  const AddGuestScreen({super.key, required this.categoryId, this.guest});

  @override
  State<AddGuestScreen> createState() => _AddGuestScreenState();
}

class _AddGuestScreenState extends State<AddGuestScreen> {
  final _formKey = GlobalKey<FormState>();
  final TextEditingController _familyController = TextEditingController();
  final TextEditingController _menController = TextEditingController();
  final TextEditingController _womenController = TextEditingController();
  final TextEditingController _childrenController = TextEditingController();

  @override
  void initState() {
    super.initState();
    if (widget.guest != null) {
      _familyController.text = widget.guest!.familyName;
      _menController.text = widget.guest!.men.toString();
      _womenController.text = widget.guest!.women.toString();
      _childrenController.text = widget.guest!.children.toString();
    }
  }

  @override
  Widget build(BuildContext context) {
    final categoryProvider = Provider.of<CategoryProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(widget.guest == null ? 'Add Guest' : 'Edit Guest'),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Card(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(20),
          ),
          elevation: 6,
          shadowColor: Colors.deepPurple.shade100,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Form(
              key: _formKey,
              child: Column(
                children: [
                  _buildTextField(_familyController, 'Family Name', Icons.family_restroom),
                  const SizedBox(height: 16),
                  _buildTextField(_menController, 'Men', Icons.male, isNumber: true),
                  const SizedBox(height: 16),
                  _buildTextField(_womenController, 'Women', Icons.female, isNumber: true),
                  const SizedBox(height: 16),
                  _buildTextField(_childrenController, 'Children', Icons.child_care, isNumber: true),
                  const SizedBox(height: 30),
                  Container(
                    width: double.infinity,
                    height: 50,
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(30),
                      gradient: const LinearGradient(
                        colors: [Colors.purple, Colors.pink],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.pink.withOpacity(0.4),
                          spreadRadius: 2,
                          blurRadius: 8,
                          offset: const Offset(0, 3),
                        ),
                      ],
                    ),
                    child: ElevatedButton(
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.transparent,
                        shadowColor: Colors.transparent,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(30)),
                      ),
                      onPressed: () {
                        if (_formKey.currentState!.validate()) {
                          final guest = GuestEntry(
                            id: widget.guest?.id ?? const Uuid().v4(),
                            familyName: _familyController.text.trim(),
                            men: int.parse(_menController.text),
                            women: int.parse(_womenController.text),
                            children: int.parse(_childrenController.text),
                          );

                          if (widget.guest == null) {
                            categoryProvider.addGuest(widget.categoryId, guest);
                          } else {
                            categoryProvider.editGuest(widget.categoryId, guest);
                          }

                          Navigator.pop(context);
                        }
                      },
                      child: Text(
                        widget.guest == null ? 'Add Guest' : 'Save Changes',
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildTextField(TextEditingController controller, String label, IconData icon,
      {bool isNumber = false}) {
    return TextFormField(
      controller: controller,
      keyboardType: isNumber ? TextInputType.number : TextInputType.text,
      validator: (value) {
        if (value == null || value.isEmpty) {
          return 'Enter $label';
        }
        if (isNumber && int.tryParse(value) == null) {
          return 'Enter valid number';
        }
        return null;
      },
      decoration: InputDecoration(
        prefixIcon: Icon(icon, color: Colors.deepPurple),
        labelText: label,
        filled: true,
        fillColor: Colors.deepPurple.shade50,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(20),
          borderSide: BorderSide.none,
        ),
      ),
    );
  }
}
