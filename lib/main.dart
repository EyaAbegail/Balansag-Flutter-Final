import 'package:flutter/material.dart';
import 'quote_model.dart';
import 'quote_list_page.dart';
import 'favorites_page.dart';
import 'add_quote_page.dart';
import 'quote_detail_page.dart';

void main() {
  runApp(QuickQuotesApp());
}

class QuickQuotesApp extends StatelessWidget {
  const QuickQuotesApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Quick Quotes',
      theme: ThemeData(
        primarySwatch: Colors.deepPurple,
        fontFamily: 'Poppins',
        textTheme: const TextTheme(
          titleLarge: TextStyle(fontSize: 20.0, fontWeight: FontWeight.bold),
          bodyMedium: TextStyle(fontSize: 16.0),
        ),
      ),
      // Route configuration
      routes: {
        '/': (context) => MainPage(),
        '/favorites': (context) => MainPage(initialIndex: 1),
        '/add': (context) => MainPage(initialIndex: 2),
        '/detail': (context) => const QuoteDetailPage(),
      },
      initialRoute: '/',
    );
  }
}

class MainPage extends StatefulWidget {
  final int initialIndex;

  const MainPage({super.key, this.initialIndex = 0});

  @override
  _MainPageState createState() => _MainPageState();
}

class _MainPageState extends State<MainPage> {
  int _currentIndex = 0;
  final List<Quote> quotes = [
    Quote(
      id: '1',
      text: "The only way to do great work is to love what you do.",
      author: "Steve Jobs",
      category: "Inspiration",
    ),
    Quote(
      id: '2',
      text: "Innovation distinguishes between a leader and a follower.",
      author: "Steve Jobs",
      category: "Business",
    ),
    Quote(
      id: '3',
      text: "Life is what happens when you're busy making other plans.",
      author: "John Lennon",
      category: "Life",
    ),
    Quote(
      id: '4',
      text:
          "The future belongs to those who believe in the beauty of their dreams.",
      author: "Eleanor Roosevelt",
      category: "Dreams",
    ),
  ];

  final List<Quote> favoriteQuotes = [];

  @override
  void initState() {
    super.initState();
    _currentIndex = widget.initialIndex;
  }

  // Function passed as parameter
  void _addQuote(Quote newQuote) {
    setState(() {
      quotes.insert(0, newQuote);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
        content: Text('Quote added successfully!'),
        backgroundColor: Colors.green,
      ),
    );
  }

  // Function passed as parameter
  void _toggleFavorite(Quote quote) {
    setState(() {
      if (favoriteQuotes.contains(quote)) {
        favoriteQuotes.remove(quote);
      } else {
        favoriteQuotes.add(quote);
      }
    });
  }

  // Function passed as parameter
  void _deleteQuote(Quote quote) {
    setState(() {
      quotes.remove(quote);
      favoriteQuotes.remove(quote);
    });
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(
          content: Text('Quote deleted'), backgroundColor: Colors.red),
    );
  }

  void _navigateToDetail(Quote quote) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => QuoteDetailPage(quote: quote)),
    );
  }

  @override
  Widget build(BuildContext context) {
    final List<Widget> pages = [
      QuoteListPage(
        quotes: quotes,
        onToggleFavorite: _toggleFavorite,
        onDeleteQuote: _deleteQuote,
        favoriteQuotes: favoriteQuotes,
        onQuoteTap: _navigateToDetail,
      ),
      FavoritesPage(
        favoriteQuotes: favoriteQuotes,
        onToggleFavorite: _toggleFavorite,
        onQuoteTap: _navigateToDetail,
      ),
      AddQuotePage(onAddQuote: _addQuote),
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Row(
          children: [
            Icon(Icons.format_quote, color: Colors.amber),
            SizedBox(width: 10),
            Text(
              'Quick Quotes',
              style: TextStyle(
                color: Colors.white,
                fontWeight: FontWeight.bold,
                fontSize: 24,
                fontFamily: 'Poppins',
              ),
            ),
          ],
        ),
        backgroundColor: Colors.deepPurple[800],
        elevation: 8,
        actions: [
          IconButton(
            icon: const Icon(Icons.search, color: Colors.white),
            onPressed: () {
              // Search functionality
            },
          ),
          PopupMenuButton<String>(
            onSelected: (value) {
              if (value == 'settings') {
                // Navigate to settings
              }
            },
            itemBuilder: (BuildContext context) => [
              const PopupMenuItem<String>(
                value: 'settings',
                child: Row(
                  children: [
                    Icon(Icons.settings, color: Colors.deepPurple),
                    SizedBox(width: 8),
                    Text('Settings'),
                  ],
                ),
              ),
            ],
          ),
        ],
      ),
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Colors.deepPurple[50]!,
              Colors.blue[50]!,
              Colors.purple[50]!,
            ],
          ),
        ),
        child: pages[_currentIndex],
      ),
      bottomNavigationBar: BottomAppBar(
        color: Colors.deepPurple[800],
        shape: const CircularNotchedRectangle(),
        notchMargin: 8.0,
        child: Container(
          height: 60,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.spaceAround,
            children: [
              _buildNavItem(Icons.format_quote, 'Quotes', 0),
              _buildNavItem(Icons.favorite, 'Favorites', 1),
              _buildNavItem(Icons.add, 'Add', 2),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          setState(() {
            _currentIndex = 2;
          });
        },
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
        child: Icon(Icons.add, size: 30),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
    );
  }

  Widget _buildNavItem(IconData icon, String label, int index) {
    return Expanded(
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: () {
            setState(() {
              _currentIndex = index;
            });
          },
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                icon,
                color: _currentIndex == index ? Colors.amber : Colors.white70,
                size: 24,
              ),
              const SizedBox(height: 4),
              Text(
                label,
                style: TextStyle(
                  color: _currentIndex == index ? Colors.amber : Colors.white70,
                  fontSize: 12,
                  fontWeight: _currentIndex == index
                      ? FontWeight.bold
                      : FontWeight.normal,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
