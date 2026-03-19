import 'package:flutter/material.dart';
import 'package:tickets/pages/events.dart';
import 'package:tickets/pages/tickets.dart';
import 'package:tickets/pages/records.dart';
import 'package:tickets/pages/event_details.dart';
import 'package:tickets/pages/create_ticket.dart';
import 'package:tickets/models/events_json.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(debugShowCheckedModeBanner: false, home: MainScreen());
  }
}

class MainScreen extends StatefulWidget {
  @override
  _MainScreenState createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;
  Events_json? _selectedEvent;

  final List<Widget> _pages = [];

  @override
  void initState() {
    super.initState();
    _pages.addAll([
      Events(onEventSelected: _openEventDetails),
      Tickets(onCreateTicket: _createTicket),
      AudioRecords(),
      Container(), // Placeholder для деталей события
      CreateTicket(onBack: _goBackTickets,),
    ]);
  }

  void _openEventDetails(Events_json event) {
    setState(() {
      _selectedEvent = event;
      _selectedIndex = 3; // Переключаемся на экран деталей события
    });
  }

  void _goBackEvents() {
    setState(() {
      _selectedIndex = 0; // Возврат на главный экран событий
    });
  }

  void _createTicket() {
    setState(() {
      _selectedIndex = 4;
    });
  }

  void _goBackTickets() {
    setState(() {
      _selectedIndex = 1; // Возврат на главный экран событий
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          _pages[0],
          _pages[1],
          _pages[2],
          _selectedEvent != null
            ? EventDetails(
              event: _selectedEvent!,
              onBack: _goBackEvents,
            ) // Экран деталей
            : Container(),
          _pages[4],
        ],
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex:
            _selectedIndex == 3
                ? 0
                : (_selectedIndex == 4 ? 1 : _selectedIndex),
        onTap: (index) => setState(() => _selectedIndex = index),
        selectedItemColor: Colors.orangeAccent,
        unselectedItemColor: Colors.grey,
        type: BottomNavigationBarType.fixed,
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.event), label: 'События'),
          BottomNavigationBarItem(
            icon: Icon(Icons.confirmation_num),
            label: 'Билеты',
          ),
          BottomNavigationBarItem(icon: Icon(Icons.article), label: 'Записи'),
        ],
      ),
    );
  }
}
