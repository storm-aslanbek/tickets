import 'package:tickets/models/events_json.dart';
import 'package:flutter/material.dart';
import 'dart:convert';
import 'package:flutter/services.dart' show rootBundle;

class Events extends StatefulWidget {
  final Function(Events_json) onEventSelected;

  Events({required this.onEventSelected});

  @override
  State<Events> createState() => _EventsState();
}

class _EventsState extends State<Events> {
  List<Events_json> events = [];

  @override
  void initState() {
    super.initState();
    loadEvents();
  }

  Future<void> loadEvents() async {
    final String response = await rootBundle.loadString(
      'assets/events_data.json',
    );
    final List<dynamic> data = json.decode(response);
    setState(() {
      events = data.map((event) => Events_json.fromJson(event)).toList();
    });
  }

  String filterStatus = "Все";
  List<Events_json> filterEvents() {
    if (filterStatus == "Все") {
      return events;
    } else {
      return events.where((event) => event.read_status == filterStatus).toList();
    }
  }

  void updateReadStatus(int index) {
    int realIndex = events.indexWhere((e) => e.title == filterEvents()[index].title);
    if (realIndex != -1) {
      setState(() {
        events[realIndex].read_status = "Прочитано";
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    List<Events_json> filteredEvents = filterEvents();

    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Список событий",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.orangeAccent,
          ),
        ),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              MaterialButton(
                onPressed: () {
                  setState(() {
                    filterStatus = "Все";
                  });
                },
                color: filterStatus == "Все" ? Colors.orangeAccent : Colors.grey[300],
                child: Text(
                  "Все",
                  style: TextStyle(
                    fontSize: 16, 
                    fontWeight: FontWeight.bold,
                    color: filterStatus == "Все" ? Colors.white : Colors.black,
                  ),
                ),
              ),
              MaterialButton(
                onPressed: () {
                  setState(() {
                    filterStatus = "Непрочитано";
                  });
                },
                color: filterStatus == "Непрочитано" ? Colors.orangeAccent : Colors.grey[300],
                child: Text(
                  "Непрочитанное",
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: filterStatus == "Непрочитано" ? Colors.white : Colors.black,
                  ),
                ),
              ),
              MaterialButton(
                onPressed: () {
                  setState(() {
                    filterStatus = "Прочитано";
                  });
                },
                color: filterStatus == "Прочитано" ? Colors.orangeAccent : Colors.grey[300],
                child: Text(
                  "Прочитанное",
                  style: TextStyle(
                    fontSize: 16, 
                    fontWeight: FontWeight.bold,
                    color: filterStatus == "Прочитано" ? Colors.white : Colors.black,
                  ),
                ),
              ),
            ],
          ),
          Expanded(
            child: ListView.builder(
              itemCount: filteredEvents.length,
              itemBuilder: (BuildContext context, int index) {
                return InkWell(
                  onTap: () {
                    updateReadStatus(index);
                    widget.onEventSelected(filteredEvents[index]);
                  },
                  child: Column(
                    children: [
                      Card(
                        elevation: 4, // Добавляем тень для красоты
                        margin: EdgeInsets.all(10), // Внешний отступ
                        child: Padding(
                          padding: EdgeInsets.all(10), // Внутренний отступ
                          child: Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              ClipRRect(
                                borderRadius: BorderRadius.circular(10), // Закругляем углы картинки
                                child: Image.asset(
                                  filteredEvents[index].image1,
                                  width: 120,
                                  height: 120,
                                  fit: BoxFit.cover, // Обрезаем картинку, чтобы она хорошо вписалась
                                ),
                              ),
                              SizedBox(width: 10), // Добавляем отступ между картинкой и текстом
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(
                                      filteredEvents[index].title,
                                      style: TextStyle(
                                        fontSize: 16,
                                        fontWeight: FontWeight.bold,
                                      ),
                                    ),
                                    SizedBox(height: 5), // Добавляем расстояние между заголовком и описанием
                                    Text(
                                      filteredEvents[index].description,
                                      style: TextStyle(
                                        fontSize: 14,
                                        color: Colors.grey[700],
                                      ),
                                      maxLines: 2,
                                      overflow: TextOverflow.ellipsis,
                                    ),
                                    SizedBox(height: 15),
                                    Text(
                                      filteredEvents[index].read_status,
                                      style: TextStyle(
                                        fontWeight: FontWeight.bold,
                                        fontSize: 16,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
