import 'package:flutter/material.dart';

class Character {
  final String name;
  final String height;
  final String mass;
  final String hairColor;
  final String skinColor;
  final String eyeColor;
  final String birthYear;
  final String gender;
  final String homeworld;
  final List<String> films;
  final String url;

  Character({
    required this.name,
    required this.height,
    required this.mass,
    required this.hairColor,
    required this.skinColor,
    required this.eyeColor,
    required this.birthYear,
    required this.gender,
    required this.homeworld,
    required this.films,
    required this.url,
  });

  // Factory constructor untuk parsing JSON dari API
  factory Character.fromJson(Map<String, dynamic> json) {
    return Character(
      name: json['name'] ?? 'Unknown',
      height: json['height'] ?? 'Unknown',
      mass: json['mass'] ?? 'Unknown',
      hairColor: json['hair_color'] ?? 'Unknown',
      skinColor: json['skin_color'] ?? 'Unknown',
      eyeColor: json['eye_color'] ?? 'Unknown',
      birthYear: json['birth_year'] ?? 'Unknown',
      gender: json['gender'] ?? 'Unknown',
      homeworld: json['homeworld'] ?? '',
      films: List<String>.from(json['films'] ?? []),
      url: json['url'] ?? '',
    );
  }

  // Getter untuk ID dari URL
  int get id {
    final uri = Uri.parse(url);
    final segments = uri.pathSegments;
    if (segments.length >= 2) {
      return int.tryParse(segments[segments.length - 2]) ?? 0;
    }
    return 0;
  }

  // Getter untuk warna berdasarkan gender
  Color get genderColor {
    switch (gender.toLowerCase()) {
      case 'male':
        return Colors.blue;
      case 'female':
        return Colors.pink;
      case 'hermaphrodite':
        return Colors.purple;
      default:
        return Colors.grey;
    }
  }

  // Getter untuk icon berdasarkan gender
  IconData get genderIcon {
    switch (gender.toLowerCase()) {
      case 'male':
        return Icons.male;
      case 'female':
        return Icons.female;
      default:
        return Icons.person;
    }
  }

  // Getter untuk warna tema berdasarkan eye color
  Color get themeColor {
    switch (eyeColor.toLowerCase()) {
      case 'blue':
      case 'blue-gray':
        return Colors.blue;
      case 'brown':
      case 'dark':
        return Colors.brown;
      case 'yellow':
      case 'gold':
        return Colors.amber;
      case 'red':
        return Colors.red;
      case 'green':
      case 'hazel':
        return Colors.green;
      default:
        return Colors.indigo;
    }
  }

  // Getter untuk icon karakter
  IconData get characterIcon {
    if (name.toLowerCase().contains('skywalker')) {
      return Icons.star;
    } else if (name.toLowerCase().contains('vader') || 
               name.toLowerCase().contains('darth')) {
      return Icons.dangerous;
    } else if (name.toLowerCase().contains('yoda')) {
      return Icons.self_improvement;
    } else if (name.toLowerCase().contains('solo')) {
      return Icons.flight;
    } else if (name.toLowerCase().contains('leia')) {
      return Icons.favorite;
    } else if (name.toLowerCase().contains('kenobi')) {
      return Icons.local_fire_department;
    }
    return Icons.person;
  }

  // Getter untuk jumlah film
  int get filmCount => films.length;

  // Getter untuk image URL (menggunakan placeholder berdasarkan ID)
  String get imageUrl {
    // Menggunakan UI Avatars sebagai placeholder
    return 'https://ui-avatars.com/api/?name=${Uri.encodeComponent(name)}&size=200&background=${themeColor.value.toRadixString(16).substring(2)}&color=fff&bold=true';
  }

  // Getter untuk status BMI
  String get bodyType {
    if (height == 'unknown' || mass == 'unknown') return 'Unknown';
    
    final heightNum = double.tryParse(height);
    final massNum = double.tryParse(mass.replaceAll(',', ''));
    
    if (heightNum == null || massNum == null) return 'Unknown';
    if (heightNum == 0) return 'Unknown';
    
    final bmi = massNum / ((heightNum / 100) * (heightNum / 100));
    
    if (bmi < 18.5) return 'Slim';
    if (bmi < 25) return 'Normal';
    if (bmi < 30) return 'Heavy';
    return 'Very Heavy';
  }

  // Getter untuk height category
  String get heightCategory {
    if (height == 'unknown') return 'Unknown';
    
    final heightNum = double.tryParse(height);
    if (heightNum == null) return 'Unknown';
    
    if (heightNum < 100) return 'Very Short';
    if (heightNum < 160) return 'Short';
    if (heightNum < 180) return 'Average';
    if (heightNum < 200) return 'Tall';
    return 'Very Tall';
  }
}