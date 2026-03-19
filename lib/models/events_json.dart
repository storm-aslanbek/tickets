import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

class Events_json {
  final String title;
  final String description;
  final String image1;
  final String image2;
  final String image3;
  late var read_status;

  Events_json({
    required this.title,
    required this.description,
    required this.image1,
    required this.image2,
    required this.image3,
    required this.read_status,
  });

  factory Events_json.fromJson(Map<String, dynamic> json) {
    return Events_json(
      title: json['title'],
      description: json['description'],
      image1: json['image1'],
      image2: json['image2'],
      image3: json['image3'],
      read_status: "Непрочитано",
    );
  }
}

class Tickets_json {
  final String type;
  final String name;
  final String imageUrl;
  final String time;
  final String seat;

  Tickets_json({
    required this.type,
    required this.name,
    required this.imageUrl,
    required this.time,
    required this.seat,
  });

  factory Tickets_json.fromJson(Map<String, dynamic> json) {
    return Tickets_json(
      type: json['type'],
      name: json['name'],
      imageUrl: json['imageUrl'],
      time: json['time'],
      seat: json['seat'],
    );
  }

}
