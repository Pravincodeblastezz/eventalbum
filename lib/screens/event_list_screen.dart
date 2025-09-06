import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../providers/event_provider.dart';
import 'album_screen.dart';

class EventListScreen extends StatefulWidget {
  const EventListScreen({super.key});

  @override
  State<EventListScreen> createState() => _EventListScreenState();
}

class _EventListScreenState extends State<EventListScreen> {
  int _selectedIndex = 0;

  @override
  void initState() {
    super.initState();
    // ✅ Safe: runs after first frame is rendered
    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<EventProvider>().loadEvents();
    });
  }

  void _onNavTap(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    final provider = context.watch<EventProvider>();

    final screens = [
      provider.loading
          ? const Center(child: CircularProgressIndicator(color: Color(0xFFFFC107)))
          : ListView.builder(
        itemCount: provider.events.length,
        itemBuilder: (context, index) {
          final event = provider.events[index];
          return Card(
            color: Colors.grey[900],
            margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 12),
            child: InkWell(
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => AlbumScreen(
                      eventId: event.id,
                      eventName: event.name,
                    ),
                  ),
                );
              },
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    color: Colors.grey[850],
                    height: 150,
                    child: Center(
                      child: Icon(Icons.image, size: 60, color: Colors.grey[600]),
                    ),
                  ),
                  Container(
                    color: const Color(0xFFFFC107),
                    padding: const EdgeInsets.all(6),
                    child: Text(
                      event.name,
                      style: const TextStyle(
                        color: Colors.black,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
      const Center(
        child: Text("Profile Screen", style: TextStyle(color: Colors.white)),
      ),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text("Assignment App")),
      body: screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        backgroundColor: Colors.grey[900],
        selectedItemColor: const Color(0xFFFFC107),
        unselectedItemColor: Colors.white54,
        currentIndex: _selectedIndex,
        onTap: _onNavTap,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.celebration), label: "Events"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Profile"),
        ],
      ),
    );
  }
}
