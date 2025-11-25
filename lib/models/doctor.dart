import 'package:cloud_firestore/cloud_firestore.dart';

class Doctor {
  final String id;
  final String name;
  final String specialty;
  final int experience; // years of experience
  final double rating;
  final String imageUrl;
  final String qualification;
  final String about;
  final List<String> availableDays; // e.g., ['Monday', 'Tuesday', 'Wednesday']
  final String availableTime; // e.g., '9:00 AM - 5:00 PM'
  final double consultationFee;

  Doctor({
    required this.id,
    required this.name,
    required this.specialty,
    required this.experience,
    required this.rating,
    required this.imageUrl,
    required this.qualification,
    required this.about,
    required this.availableDays,
    required this.availableTime,
    required this.consultationFee,
  });

  // Convert Doctor to Map for Firestore
  Map<String, dynamic> toMap() {
    return {
      'name': name,
      'specialty': specialty,
      'experience': experience,
      'rating': rating,
      'imageUrl': imageUrl,
      'qualification': qualification,
      'about': about,
      'availableDays': availableDays,
      'availableTime': availableTime,
      'consultationFee': consultationFee,
    };
  }

  // Create Doctor from Firestore document
  factory Doctor.fromFirestore(DocumentSnapshot doc) {
    Map<String, dynamic> data = doc.data() as Map<String, dynamic>;
    return Doctor(
      id: doc.id,
      name: data['name'] ?? '',
      specialty: data['specialty'] ?? '',
      experience: data['experience'] ?? 0,
      rating: (data['rating'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      qualification: data['qualification'] ?? '',
      about: data['about'] ?? '',
      availableDays: List<String>.from(data['availableDays'] ?? []),
      availableTime: data['availableTime'] ?? '',
      consultationFee: (data['consultationFee'] ?? 0).toDouble(),
    );
  }

  // Create Doctor from Map
  factory Doctor.fromMap(Map<String, dynamic> data, String id) {
    return Doctor(
      id: id,
      name: data['name'] ?? '',
      specialty: data['specialty'] ?? '',
      experience: data['experience'] ?? 0,
      rating: (data['rating'] ?? 0).toDouble(),
      imageUrl: data['imageUrl'] ?? '',
      qualification: data['qualification'] ?? '',
      about: data['about'] ?? '',
      availableDays: List<String>.from(data['availableDays'] ?? []),
      availableTime: data['availableTime'] ?? '',
      consultationFee: (data['consultationFee'] ?? 0).toDouble(),
    );
  }
}
