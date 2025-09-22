import 'package:flutter/material.dart';
import 'package:flutter_slidable/flutter_slidable.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Flutter Slidable',
      debugShowCheckedModeBanner: false,
      home: MyHomePage(title: 'GeeksForGeeks'),
    );
  }
}

class MyHomePage extends StatefulWidget {
  MyHomePage({super.key, required this.title});

  final String title;

  @override
  _MyHomePageState createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  var items = List<int>.generate(20, (index) => index + 1);

  // Helper method to create a slide transition route to the next page
  Route _createSlideRoute(Widget page) {
    return PageRouteBuilder(
      pageBuilder: (context, animation, secondaryAnimation) => page,
      transitionsBuilder: (context, animation, secondaryAnimation, child) {
        const begin = Offset(1.0, 0.0); // Slide in from the right
        const end = Offset.zero;
        const curve = Curves.ease;

        var tween = Tween(begin: begin, end: end).chain(
          CurveTween(curve: curve),
        );

        return SlideTransition(
          position: animation.drive(tween),
          child: child,
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // Light grey background for the body
      appBar: AppBar(
        title: Text(widget.title),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      drawer: Drawer(
        // Simple drawer with menu items
        child: ListView(
          padding: EdgeInsets.zero,
          children: [
            const DrawerHeader(
              decoration: BoxDecoration(
                color: Colors.green,
              ),
              child: Text(
                'Menu',
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 24,
                ),
              ),
            ),
            ListTile(
              leading: const Icon(Icons.home),
              title: const Text('Home'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
              },
            ),
            ListTile(
              leading: const Icon(Icons.settings),
              title: const Text('Settings'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Add navigation logic here if needed
              },
            ),
            ListTile(
              leading: const Icon(Icons.info),
              title: const Text('About'),
              onTap: () {
                Navigator.pop(context); // Close the drawer
                // Add navigation logic here if needed
              },
            ),
          ],
        ),
      ),
      body: ListView.builder(
        itemCount: items.length,
        itemBuilder: (context, index) {
          // Return a Slidable widget for each list item
          return Slidable(
            key: ValueKey(items[index]), // Unique key
            // Define actions for the left side of the list item
            startActionPane: ActionPane(
              motion: const ScrollMotion(),
              children: [
                // Define a delete action
                SlidableAction(
                  onPressed: (BuildContext context) {
                    if (items.isNotEmpty) {
                      // Safety check
                      final itemToRemove = items[index];
                      setState(() {
                        items.remove(itemToRemove); // Remove by value
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Item $itemToRemove deleted'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  backgroundColor: const Color(0xFFFE4A49),
                  foregroundColor: Colors.white,
                  icon: Icons.delete,
                  label: 'Delete',
                ),
                // Define a share action
                SlidableAction(
                  onPressed: (BuildContext context) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Item shared'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  backgroundColor: const Color(0xFF21B7CA),
                  foregroundColor: Colors.white,
                  icon: Icons.share,
                  label: 'Share',
                ),
              ],
            ),
            // Define actions for the right side of the list item
            endActionPane: ActionPane(
              motion: const ScrollMotion(),
              children: [
                // Define an archive action
                SlidableAction(
                  flex: 2,
                  onPressed: (BuildContext context) {
                    if (items.isNotEmpty) {
                      // Safety check
                      final itemToRemove = items[index];
                      setState(() {
                        items.remove(itemToRemove); // Remove by value
                      });
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text('Item $itemToRemove archived'),
                          duration: const Duration(seconds: 2),
                        ),
                      );
                    }
                  },
                  backgroundColor: const Color(0xFF7BC043),
                  foregroundColor: Colors.white,
                  icon: Icons.archive,
                  label: 'Archive',
                ),
                // Define a save action
                SlidableAction(
                  onPressed: (BuildContext context) {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(
                        content: const Text('Item Saved'),
                        duration: const Duration(seconds: 2),
                      ),
                    );
                  },
                  backgroundColor: const Color(0xFF0392CF),
                  foregroundColor: Colors.white,
                  icon: Icons.save,
                  label: 'Save',
                ),
              ],
            ),
            // Define the main content of the list item
            child: ListTile(title: Text('Item ${items[index]}')),
          );
        },
      ),
      floatingActionButton: FloatingActionButton(
        // Slide button at the bottom
        onPressed: () {
          Navigator.of(context).push(
            _createSlideRoute(
              NextPage(), // Navigate to the next page with slide animation
            ),
          );
        },
        backgroundColor: Colors.green, // Matches the AppBar theme
        child: const Icon(Icons.arrow_forward,
            color: Colors.white), // Arrow icon for "next"
      ),
    );
  }
}

// New Page: Simple next page with some content (you can customize this)
class NextPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[200], // Consistent background
      appBar: AppBar(
        title: const Text('Next Page'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
        leading: IconButton(
          // Back button with slide transition (default)
          icon: const Icon(Icons.arrow_back),
          onPressed: () => Navigator.pop(context),
        ),
      ),
      body: const Center(
        child: Padding(
          padding: EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(
                Icons.check_circle,
                size: 100,
                color: Colors.green,
              ),
              SizedBox(height: 16),
              Text(
                'Welcome to the Next Page!',
                style: TextStyle(
                  fontSize: 24,
                  fontWeight: FontWeight.bold,
                ),
                textAlign: TextAlign.center,
              ),
              SizedBox(height: 8),
              Text(
                'This page was slid into view from the previous screen.\n\nYou can add more content here, like another list or form.',
                style: TextStyle(fontSize: 16),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
