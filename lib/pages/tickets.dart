import 'dart:convert';
import 'dart:io';

import 'package:flutter/material.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tickets/models/events_json.dart';

class Tickets extends StatefulWidget {
  final Function() onCreateTicket;

  Tickets({required this.onCreateTicket});



  @override
  State<Tickets> createState() => _TicketsState();
}

class _TicketsState extends State<Tickets> {
  List<Tickets_json> opening_tickets = [];
  List<Tickets_json> closing_tickets = [];

  @override
  void initState() {
    super.initState();
    loadTickets();
  }

  Future<void> loadTickets() async {
    try {
      final dir = await getApplicationDocumentsDirectory();
      final file = File('${dir.path}/tickets_data.json');

      if (await file.exists()) {
        final contents = await file.readAsString();
        final List<dynamic> jsonData = json.decode(contents);

        setState(() {
          opening_tickets = jsonData
              .map((e) => Tickets_json.fromJson(e))
              .where((ticket) => ticket.type == "Церемония открытия")
              .toList();

          closing_tickets = jsonData
              .map((e) => Tickets_json.fromJson(e))
              .where((ticket) => ticket.type == "Церемония закрытия")
              .toList();
        });
      } else {
        print('Файл не найден');
      }
    } catch (e) {
      print('Ошибка при загрузке билетов: $e');
    }
  }


  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        elevation: 0,
        title: Text(
          "Список билетов",
          style: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 26,
            color: Colors.orangeAccent,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          SizedBox(height: 15),
          _buildAddTicketButton(),
          SizedBox(height: 20),
          _buildSectionTitle("Билеты на церемонию открытия"),
          _buildReorderableTicketList(opening_tickets, Colors.blueAccent),
          Divider(thickness: 1.5),
          _buildSectionTitle("Билеты на церемонию закрытия"),
          _buildReorderableTicketList(closing_tickets, Colors.redAccent),
        ],
      ),
    );
  }

  /// Виджет для кнопки добавления билета
  Widget _buildAddTicketButton() {
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 20),
      child: InkWell(
        onTap: () {
          widget.onCreateTicket();
        },
        borderRadius: BorderRadius.circular(30),
        child: Container(
          padding: EdgeInsets.symmetric(vertical: 14, horizontal: 24),
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [Colors.orangeAccent, Colors.deepOrange],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
            borderRadius: BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color: Colors.orange.withOpacity(0.5),
                blurRadius: 8,
                offset: Offset(0, 4),
              ),
            ],
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(Icons.add, color: Colors.white, size: 24),
              SizedBox(width: 10),
              Text(
                "Создать новый билет",
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                  color: Colors.white,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// Виджет для заголовков секций
  Widget _buildSectionTitle(String title) {
    return Padding(
      padding: EdgeInsets.symmetric(vertical: 8),
      child: Text(
        title,
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.brown,
        ),
      ),
    );
  }

  /// Виджет для перетаскиваемого списка билетов
  Widget _buildReorderableTicketList(List<Tickets_json> tickets, Color color) {
    return Expanded(
      child: ReorderableListView.builder(
        itemCount: tickets.length,
        buildDefaultDragHandles: false, // Используем кастомную область для перетаскивания
        itemBuilder: (BuildContext context, int index) {
          return Dismissible(
            key: Key(tickets[index].name),
            direction: DismissDirection.horizontal,
            background: Container(
              color: Colors.red,
              alignment: Alignment.centerRight,
              padding: EdgeInsets.only(right: 20),
              child: Icon(Icons.delete, color: Colors.white, size: 30),
            ),
            onDismissed: (direction) {
              setState(() {
                tickets.removeAt(index);
              });
            },
            child: Card(
              elevation: 5,
              margin: EdgeInsets.symmetric(horizontal: 15, vertical: 8),
              shape: RoundedRectangleBorder(
                borderRadius: BorderRadius.circular(12),
              ),
              child: ListTile(
                contentPadding: EdgeInsets.symmetric(horizontal: 20, vertical: 10),
                leading: Icon(Icons.airplane_ticket, color: color, size: 30),
                title: Text(
                  "Имя:${tickets[index].name} \nМесто:${tickets[index].seat}",
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.w600),
                ),
                trailing: ReorderableDragStartListener(
                  index: index,
                  child: Icon(Icons.drag_handle, color: Colors.grey, size: 26),
                ),
              ),
            ),
          );
        },
        onReorder: (oldIndex, newIndex) {
          setState(() {
            if (newIndex > oldIndex) newIndex--;
            final item = tickets.removeAt(oldIndex);
            tickets.insert(newIndex, item);
          });
        },
      ),
    );
  }
}
