import 'package:cloud_firestore/cloud_firestore.dart';
import '../models/appointment.dart';
import '../models/doctor.dart';

class AppointmentService {
  final FirebaseFirestore _firestore = FirebaseFirestore.instance;

  // Create a new appointment
  Future<String> createAppointment({
    required String userId,
    required Doctor doctor,
    required DateTime appointmentDate,
    required String appointmentTime,
    String? notes,
  }) async {
    try {
      Appointment appointment = Appointment(
        id: '',
        userId: userId,
        doctorId: doctor.id,
        doctorName: doctor.name,
        doctorSpecialty: doctor.specialty,
        doctorImageUrl: doctor.imageUrl,
        appointmentDate: appointmentDate,
        appointmentTime: appointmentTime,
        status: AppointmentStatus.pending,
        notes: notes,
        createdAt: DateTime.now(),
      );

      DocumentReference docRef = await _firestore
          .collection('appointments')
          .add(appointment.toMap());

      return docRef.id;
    } catch (e) {
      throw Exception('Failed to create appointment: $e');
    }
  }

  // Get appointments for a user
  Stream<List<Appointment>> getUserAppointments(String userId) {
    return _firestore
        .collection('appointments')
        .where('userId', isEqualTo: userId)
        .orderBy('appointmentDate', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Appointment.fromFirestore(doc))
          .toList();
    });
  }

  // Get upcoming appointments for a user
  Stream<List<Appointment>> getUpcomingAppointments(String userId) {
    DateTime now = DateTime.now();
    return _firestore
        .collection('appointments')
        .where('userId', isEqualTo: userId)
        .where('appointmentDate', isGreaterThanOrEqualTo: Timestamp.fromDate(now))
        .orderBy('appointmentDate')
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Appointment.fromFirestore(doc))
          .where((appointment) =>
              appointment.status != AppointmentStatus.cancelled &&
              appointment.status != AppointmentStatus.completed)
          .toList();
    });
  }

  // Get past appointments for a user
  Stream<List<Appointment>> getPastAppointments(String userId) {
    DateTime now = DateTime.now();
    return _firestore
        .collection('appointments')
        .where('userId', isEqualTo: userId)
        .where('appointmentDate', isLessThan: Timestamp.fromDate(now))
        .orderBy('appointmentDate', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs
          .map((doc) => Appointment.fromFirestore(doc))
          .toList();
    });
  }

  // Update appointment status
  Future<void> updateAppointmentStatus({
    required String appointmentId,
    required AppointmentStatus status,
  }) async {
    try {
      await _firestore.collection('appointments').doc(appointmentId).update({
        'status': status.name,
      });
    } catch (e) {
      throw Exception('Failed to update appointment status: $e');
    }
  }

  // Cancel appointment
  Future<void> cancelAppointment(String appointmentId) async {
    await updateAppointmentStatus(
      appointmentId: appointmentId,
      status: AppointmentStatus.cancelled,
    );
  }

  // Get all doctors
  Stream<List<Doctor>> getAllDoctors() {
    return _firestore
        .collection('doctors')
        .orderBy('rating', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Doctor.fromFirestore(doc)).toList();
    });
  }

  // Get doctors by specialty
  Stream<List<Doctor>> getDoctorsBySpecialty(String specialty) {
    return _firestore
        .collection('doctors')
        .where('specialty', isEqualTo: specialty)
        .orderBy('rating', descending: true)
        .snapshots()
        .map((snapshot) {
      return snapshot.docs.map((doc) => Doctor.fromFirestore(doc)).toList();
    });
  }

  // Get a single doctor
  Future<Doctor?> getDoctor(String doctorId) async {
    try {
      DocumentSnapshot doc =
          await _firestore.collection('doctors').doc(doctorId).get();
      if (doc.exists) {
        return Doctor.fromFirestore(doc);
      }
      return null;
    } catch (e) {
      throw Exception('Failed to get doctor: $e');
    }
  }
}
