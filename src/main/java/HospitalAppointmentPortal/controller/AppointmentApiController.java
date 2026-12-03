package HospitalAppointmentPortal.controller;

import HospitalAppointmentPortal.model.Appointment;
import HospitalAppointmentPortal.model.Doctor;
import HospitalAppointmentPortal.service.HospitalService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import java.util.Map;

@RestController
@RequestMapping("/api")
public class AppointmentApiController {

    private final HospitalService hospitalService;

    public AppointmentApiController(HospitalService hospitalService) {
        this.hospitalService = hospitalService;
    }

    @GetMapping("/doctors")
    public List<Doctor> listDoctors(@RequestParam(required = false) String specialization) {
        return hospitalService.getAllDoctors(specialization);
    }

    @PostMapping("/doctors")
    public Doctor createDoctor(@RequestBody Doctor doctor) {
        return hospitalService.addDoctor(doctor);
    }

    @PostMapping("/appointments")
    public ResponseEntity<?> createAppointment(@RequestBody Map<String, String> payload) {
        try {
            Appointment created = hospitalService.bookAppointment(
                    Long.valueOf(payload.get("patientId")),
                    Long.valueOf(payload.get("doctorId")),
                    LocalDate.parse(payload.get("appointmentDate")),
                    LocalTime.parse(payload.get("appointmentTime")),
                    payload.getOrDefault("reason", "")
            );
            return ResponseEntity.ok(created);
        } catch (Exception ex) {
            return ResponseEntity.badRequest().body(Map.of("error", ex.getMessage()));
        }
    }

    @PatchMapping("/appointments/{id}/status")
    public ResponseEntity<?> updateStatus(@PathVariable Long id, @RequestBody Map<String, String> payload) {
        try {
            Appointment updated = hospitalService.updateAppointmentStatus(id, payload.get("status"));
            return ResponseEntity.ok(updated);
        } catch (Exception ex) {
            return ResponseEntity.badRequest().body(Map.of("error", ex.getMessage()));
        }
    }
}