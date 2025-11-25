import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../services/appointment_service.dart';
import '../models/appointment.dart';
import '../models/doctor.dart';

// Appointment Service Provider
final appointmentServiceProvider = Provider<AppointmentService>((ref) {
  return AppointmentService();
});

// All Doctors Provider
final allDoctorsProvider = StreamProvider<List<Doctor>>((ref) {
  final appointmentService = ref.watch(appointmentServiceProvider);
  return appointmentService.getAllDoctors();
});

// Doctors by Specialty Provider
final doctorsBySpecialtyProvider = StreamProvider.family<List<Doctor>, String>((ref, specialty) {
  final appointmentService = ref.watch(appointmentServiceProvider);
  if (specialty == 'All') {
    return appointmentService.getAllDoctors();
  }
  return appointmentService.getDoctorsBySpecialty(specialty);
});

// User Appointments Provider
final userAppointmentsProvider = StreamProvider.family<List<Appointment>, String>((ref, userId) {
  final appointmentService = ref.watch(appointmentServiceProvider);
  return appointmentService.getUserAppointments(userId);
});

// Upcoming Appointments Provider
final upcomingAppointmentsProvider = StreamProvider.family<List<Appointment>, String>((ref, userId) {
  final appointmentService = ref.watch(appointmentServiceProvider);
  return appointmentService.getUpcomingAppointments(userId);
});

// Past Appointments Provider
final pastAppointmentsProvider = StreamProvider.family<List<Appointment>, String>((ref, userId) {
  final appointmentService = ref.watch(appointmentServiceProvider);
  return appointmentService.getPastAppointments(userId);
});

// Selected Specialty State Provider
final selectedSpecialtyProvider = StateProvider<String>((ref) => 'All');
