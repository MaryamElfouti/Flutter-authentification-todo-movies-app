import 'package:flutter/material.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  void _onItemTapped(int index) {
    if (index == 1) {
      Navigator.pushNamed(
        context,
        '/first',
        arguments: {
          'message': 'Hello from Home Page',
        },
      );
    } else if (index == 2) {
      Navigator.pushNamed(
        context,
        '/second',
        arguments: {
          'message': 'Hello from Home Page',
        },
      );
    } else {
      setState(() {
        _selectedIndex = 0;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Home Page'),
      ),
      body: SafeArea(
        child: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/first',
                    arguments: {
                      'message': 'Hello from Home Page',
                    },
                  );
                },
                child: const Text('Go to First Screen'),
              ),
              const SizedBox(height: 20),
              ElevatedButton(
                onPressed: () {
                  Navigator.pushNamed(
                    context,
                    '/second',
                    arguments: {
                      'message': 'Hello from Home Page',
                    },
                  );
                },
                child: const Text('Go to Second Screen'),
              ),
            ],
          ),
        ),
      ),
      bottomNavigationBar: SafeArea(
        top: false,
        child: BottomNavigationBar(
          type: BottomNavigationBarType.fixed,
          currentIndex: _selectedIndex,
          selectedItemColor: Colors.amber[800],
          onTap: _onItemTapped,
          items: const [
            BottomNavigationBarItem(
              icon: Icon(Icons.home),
              label: 'Home',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.looks_one),
              label: 'First',
            ),
            BottomNavigationBarItem(
              icon: Icon(Icons.looks_two),
              label: 'Second',
            ),
          ],
        ),
      ),
    );
  }
}