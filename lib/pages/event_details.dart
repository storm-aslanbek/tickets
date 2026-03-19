import 'package:flutter/material.dart';
import 'package:tickets/models/events_json.dart';

class EventDetails extends StatefulWidget {
  final Events_json event;
  final VoidCallback onBack;

  EventDetails({required this.event, required this.onBack});

  @override
  State<EventDetails> createState() => _EventDetailsState();
}

class _EventDetailsState extends State<EventDetails> {
  void _showFullScreenImage(String imagePath) {
    showDialog(
      context: context,
      builder: (context) => Dialog(
        child: InteractiveViewer(
          child: Image.asset(imagePath),
        ),
      ),
    );
  }

  Widget _buildImage(String imagePath) {
    return InkWell(
      onTap: () => _showFullScreenImage(imagePath),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(10),
        child: Image.asset(
          imagePath,
          width: MediaQuery.of(context).size.width * 0.3,
          height: MediaQuery.of(context).size.width * 0.3,
          fit: BoxFit.cover,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Подробности о событии",
          style: TextStyle(
            color: Colors.orangeAccent,
            fontSize: 26,
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        leading: IconButton(
          icon: Icon(Icons.arrow_back, color: Colors.orangeAccent),
          onPressed: widget.onBack,
        ),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding: EdgeInsets.all(20),
              child: Text(
                widget.event.title,
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
              ),
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildImage(widget.event.image1),
                _buildImage(widget.event.image2),
                _buildImage(widget.event.image3),
              ],
            ),
            Padding(
              padding: EdgeInsets.only(top: 16),
              child: Text(
                "Количество просмотров: 0",
                style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold),
              ),
            ),
            Padding(
              padding: EdgeInsets.all(16),
              child: Text(
                widget.event.description,
                style: TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
