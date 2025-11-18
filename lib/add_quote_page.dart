import 'package:flutter/material.dart';
import 'quote_model.dart';

class AddQuotePage extends StatefulWidget {
  final Function(Quote) onAddQuote;

  const AddQuotePage({Key? key, required this.onAddQuote}) : super(key: key);

  @override
  _AddQuotePageState createState() => _AddQuotePageState();
}

class _AddQuotePageState extends State<AddQuotePage> {
  final _formKey = GlobalKey<FormState>();
  final _quoteController = TextEditingController();
  final _authorController = TextEditingController();
  final _categoryController = TextEditingController();

  final List<String> categories = [
    'Inspiration',
    'Life',
    'Business',
    'Love',
    'Wisdom',
    'Motivation',
    'Success',
    'Friendship',
  ];

  @override
  void dispose() {
    _quoteController.dispose();
    _authorController.dispose();
    _categoryController.dispose();
    super.dispose();
  }

  void _submitQuote() {
    if (_formKey.currentState!.validate()) {
      final newQuote = Quote(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        text: _quoteController.text,
        author: _authorController.text,
        category: _categoryController.text,
      );

      widget.onAddQuote(newQuote);

      // Clear form
      _quoteController.clear();
      _authorController.clear();
      _categoryController.clear();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      child: Column(
        children: [
          Row(
            children: [
              const Icon(Icons.add_circle, color: Colors.deepPurple, size: 32),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  'Add New Quote',
                  style: TextStyle(
                    fontSize: 28,
                    fontWeight: FontWeight.bold,
                    color: Colors.deepPurple[800],
                    fontFamily: 'Poppins',
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Card(
                elevation: 6,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Form(
                    key: _formKey,
                    child: Column(
                      children: [
                        TextFormField(
                          controller: _quoteController,
                          decoration: InputDecoration(
                            labelText: 'Quote Text',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: const Icon(
                              Icons.format_quote,
                              color: Colors.deepPurple,
                            ),
                            filled: true,
                            fillColor: Colors.deepPurple[50],
                          ),
                          maxLines: 4,
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter a quote';
                            }
                            if (value.length < 10) {
                              return 'Quote should be at least 10 characters long';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        TextFormField(
                          controller: _authorController,
                          decoration: InputDecoration(
                            labelText: 'Author',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: const Icon(
                              Icons.person,
                              color: Colors.deepPurple,
                            ),
                            filled: true,
                            fillColor: Colors.deepPurple[50],
                          ),
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please enter an author';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 20),
                        DropdownButtonFormField<String>(
                          initialValue: _categoryController.text.isEmpty
                              ? null
                              : _categoryController.text,
                          decoration: InputDecoration(
                            labelText: 'Category',
                            border: OutlineInputBorder(
                              borderRadius: BorderRadius.circular(12),
                            ),
                            prefixIcon: const Icon(
                              Icons.category,
                              color: Colors.deepPurple,
                            ),
                            filled: true,
                            fillColor: Colors.deepPurple[50],
                          ),
                          items: categories.map((String category) {
                            return DropdownMenuItem<String>(
                              value: category,
                              child: Text(category),
                            );
                          }).toList(),
                          onChanged: (String? newValue) {
                            setState(() {
                              _categoryController.text = newValue!;
                            });
                          },
                          validator: (value) {
                            if (value == null || value.isEmpty) {
                              return 'Please select a category';
                            }
                            return null;
                          },
                        ),
                        const SizedBox(height: 30),
                        SizedBox(
                          width: double.infinity,
                          height: 56,
                          child: ElevatedButton(
                            onPressed: _submitQuote,
                            style: ElevatedButton.styleFrom(
                              backgroundColor: Colors.deepPurple,
                              foregroundColor: Colors.white,
                              shape: RoundedRectangleBorder(
                                borderRadius: BorderRadius.circular(12),
                              ),
                              elevation: 4,
                            ),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(Icons.add, size: 24),
                                SizedBox(width: 8),
                                Text(
                                  'Add Quote',
                                  style: TextStyle(
                                    fontSize: 18,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
