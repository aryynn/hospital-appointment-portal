package HospitalAppointmentPortal.service;

import HospitalAppointmentPortal.model.*;
import HospitalAppointmentPortal.repository.*;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Optional;
import java.util.Set;

@Service
public class HospitalService {

    private static final Set<String> ALLOWED_STATUSES =
            Set.of("BOOKED", "CONFIRMED", "COMPLETED", "CANCELLED");

    private final UserRepository userRepository;
    private final DoctorRepository doctorRepository;
    private final AppointmentRepository appointmentRepository;

    public HospitalService(
            UserRepository userRepository,
            DoctorRepository doctorRepository,
            AppointmentRepository appointmentRepository) {
        this.userRepository = userRepository;
        this.doctorRepository = doctorRepository;
        this.appointmentRepository = appointmentRepository;
    }

    public User registerUser(User user) {
        if (userRepository.existsByEmail(user.getEmail())) {
            throw new IllegalArgumentException("Email is already registered.");
        }
        if (user.getRole() == null || user.getRole().isBlank()) {
            user.setRole("PATIENT");
        }
        return userRepository.save(user);
    }

    public User authenticate(String email, String password) {
        return userRepository.findByEmail(email)
                .filter(u -> u.getPassword().equals(password))
                .orElseThrow(() -> new IllegalArgumentException("Invalid email or password."));
    }

    public Optional<Doctor> findDoctorForUser(User user) {
        if (user == null || user.getFullName() == null || user.getFullName().isBlank()) {
            return Optional.empty();
        }
        String cleanName = user.getFullName().trim();
        return doctorRepository.findByNameIgnoreCase(cleanName)
                .or(() -> doctorRepository.findByNameIgnoreCase("Dr. " + cleanName));
    }

    public List<Doctor> getAllDoctors(String specialization) {
        if (specialization != null && !specialization.isBlank()) {
            return doctorRepository.findBySpecializationContainingIgnoreCase(specialization.trim());
        }
        return doctorRepository.findAll();
    }

    public Doctor addDoctor(Doctor doctor) {
        if (doctor.getName() != null) {
            doctor.setName(doctor.getName().trim());
        }
        if (doctor.getSpecialization() != null) {
            doctor.setSpecialization(doctor.getSpecialization().trim());
        }
        return doctorRepository.save(doctor);
    }

    @Transactional
    public Appointment bookAppointment(Long patientId, Long doctorId, LocalDate date, LocalTime time, String reason) {
        User patient = userRepository.findById(patientId)
                .orElseThrow(() -> new IllegalArgumentException("Patient not found."));
        Doctor doctor = doctorRepository.findById(doctorId)
                .orElseThrow(() -> new IllegalArgumentException("Doctor not found."));

        boolean slotTaken = appointmentRepository
                .existsByDoctorIdAndAppointmentDateAndAppointmentTimeAndStatusNot(
                        doctorId, date, time, "CANCELLED"
                );
        if (slotTaken) {
            throw new IllegalStateException("This time slot is already booked for the selected doctor.");
        }

        Appointment appt = new Appointment();
        appt.setPatient(patient);
        appt.setDoctor(doctor);
        appt.setAppointmentDate(date);
        appt.setAppointmentTime(time);
        appt.setReason(reason);
        appt.setStatus("BOOKED");
        return appointmentRepository.save(appt);
    }

    public List<Appointment> getAppointmentsForUser(User user) {
        if ("ADMIN".equalsIgnoreCase(user.getRole())) {
            return appointmentRepository.findAll();
        }
        if ("DOCTOR".equalsIgnoreCase(user.getRole())) {
            return findDoctorForUser(user)
                    .map(doc -> appointmentRepository
                            .findByDoctorIdOrderByAppointmentDateDescAppointmentTimeDesc(doc.getId()))
                    .orElse(List.of());
        }
        return appointmentRepository.findByPatientIdOrderByAppointmentDateDescAppointmentTimeDesc(user.getId());
    }

    @Transactional
    public Appointment updateAppointmentStatus(Long appointmentId, String status) {
        String normalized = status != null ? status.trim().toUpperCase() : "";
        if (!ALLOWED_STATUSES.contains(normalized)) {
            throw new IllegalArgumentException("Invalid appointment status.");
        }
        Appointment appt = appointmentRepository.findById(appointmentId)
                .orElseThrow(() -> new IllegalArgumentException("Appointment not found."));
        appt.setStatus(normalized);
        return appointmentRepository.save(appt);
    }
}