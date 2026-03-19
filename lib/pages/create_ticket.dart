import 'package:flutter/material.dart';
import 'dart:convert';
import 'dart:io';
import 'package:path_provider/path_provider.dart';

class CreateTicket extends StatefulWidget {
  final VoidCallback onBack;

  CreateTicket({required this.onBack});

  @override
  State<CreateTicket> createState() => _CreateTicketState();
}

class _CreateTicketState extends State<CreateTicket> {
  final List<String> choices = ['Церемония открытия', 'Церемония закрытия'];
  String? selectedChoice;
  final TextEditingController nameController = TextEditingController();

  /// Получение пути к JSON файлу в пользовательской директории
  Future<File> get _localFile async {
    final dir = await getApplicationDocumentsDirectory();
    return File('${dir.path}/tickets_data.json');
  }

  /// Чтение списка всех билетов
  Future<List<dynamic>> readTickets() async {
    try {
      final file = await _localFile;
      if (await file.exists()) {
        final contents = await file.readAsString();
        return jsonDecode(contents);
      } else {
        return [];
      }
    } catch (e) {
      print("Ошибка при чтении JSON: $e");
      return [];
    }
  }

  /// Сохранение нового билета в список
  Future<void> saveTicket() async {
    final file = await _localFile;

    List<dynamic> existingTickets = await readTickets();

    Map<String, dynamic> ticketData = {
      "type": selectedChoice,
      "name": nameController.text,
      "imageUrl": "url",
      "time": "time",
      "seat": "A6",
    };

    existingTickets.add(ticketData);
    await file.writeAsString(jsonEncode(existingTickets));

    nameController.clear();

    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text("Ticket saved to JSON!")));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Создание билета",
          style: TextStyle(
            fontSize: 26,
            fontWeight: FontWeight.bold,
            color: Colors.orangeAccent,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          onPressed: widget.onBack,
          icon: Icon(Icons.arrow_back, color: Colors.orangeAccent),
        ),
      ),
      body: SingleChildScrollView(
        child: Center(
          child: Column(
          children: [
            // Выпадающий список
            Container(
              width: MediaQuery.of(context).size.width * 0.85,
              padding: EdgeInsets.symmetric(horizontal: 16, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.3),
                    spreadRadius: 2,
                    blurRadius: 6,
                    offset: Offset(0, 3),
                  ),
                ],
              ),
              child: DropdownButtonHideUnderline(
                child: DropdownButton<String>(
                  value: selectedChoice,
                  isExpanded: true,
                  icon: Icon(
                    Icons.keyboard_arrow_down_rounded,
                    color: Colors.orangeAccent,
                  ),
                  dropdownColor: Colors.white,
                  borderRadius: BorderRadius.circular(12),
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w500,
                    color: Colors.black87,
                  ),
                  items: choices.map((ceremony) {
                    return DropdownMenuItem<String>(
                      value: ceremony,
                      child: Text(ceremony),
                    );
                  }).toList(),
                  onChanged: (value) {
                    setState(() {
                      selectedChoice = value!;
                    });
                  },
                ),
              ),
            ),

            SizedBox(height: 20),

            // Поле ввода имени
            Container(
              width: MediaQuery.of(context).size.width * 0.85,
              padding: EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(12),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.withOpacity(0.2),
                    blurRadius: 8,
                    offset: Offset(0, 4),
                  ),
                ],
              ),
              child: TextField(
                decoration: InputDecoration(
                  labelText: "Введите свое имя",
                  border: InputBorder.none,
                  contentPadding: EdgeInsets.only(top: 14, bottom: 14),
                ),
                controller: nameController,
              ),
            ),
            SizedBox(height: 20),

            // Кнопка выбрать картинку
            ElevatedButton.icon(
              onPressed: () {},
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.blueAccent,
                foregroundColor: Colors.white,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
                padding: EdgeInsets.symmetric(
                  horizontal: 20,
                  vertical: 12,
                ),
              ),
              icon: Icon(Icons.image),
              label: Text("Выбрать одну картинку"),
            ),

            SizedBox(height: 20),

            // Картинка
            ClipRRect(
              borderRadius: BorderRadius.circular(16),
              child: Image.asset(
                "assets/img/festival/festival1.jpg",
                width: 250,
                height: 250,
                fit: BoxFit.cover,
              ),
            ),

            SizedBox(height: 20),

            // Кнопка создания
            ElevatedButton(
              onPressed: () {
                saveTicket();
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: Colors.orangeAccent,
                padding: EdgeInsets.symmetric(
                  horizontal: 30,
                  vertical: 14,
                ),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                "Создать",
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 20,
                  color: Colors.white,
                ),
              ),
            ),
          ],
        ),
        )
      ),
    );
  }
}
