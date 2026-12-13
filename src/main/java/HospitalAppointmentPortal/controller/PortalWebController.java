package HospitalAppointmentPortal.controller;

import HospitalAppointmentPortal.model.Appointment;
import HospitalAppointmentPortal.model.Doctor;
import HospitalAppointmentPortal.model.User;
import HospitalAppointmentPortal.service.HospitalService;
import jakarta.servlet.http.HttpSession;
import org.springframework.format.annotation.DateTimeFormat;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.time.LocalDate;
import java.time.LocalTime;

@Controller
public class PortalWebController {

    private final HospitalService hospitalService;

    public PortalWebController(HospitalService hospitalService) {
        this.hospitalService = hospitalService;
    }

    private boolean isAdmin(User user) {
        return user != null && "ADMIN".equalsIgnoreCase(user.getRole());
    }

    private boolean isDoctor(User user) {
        return user != null && "DOCTOR".equalsIgnoreCase(user.getRole());
    }

    private void populateRoleModel(User user, Model model) {
        boolean admin = isAdmin(user);
        boolean doctorRole = isDoctor(user);
        model.addAttribute("user", user);
        model.addAttribute("isAdmin", admin);
        model.addAttribute("isDoctor", doctorRole);
        if (doctorRole) {
            hospitalService.findDoctorForUser(user)
                    .ifPresent(doc -> model.addAttribute("doctorProfile", doc));
        }
    }

    @GetMapping("/")
    public String home(HttpSession session) {
        return session.getAttribute("loggedInUser") != null ? "redirect:/dashboard" : "login";
    }

    @GetMapping("/login")
    public String loginPage(HttpSession session) {
        if (session.getAttribute("loggedInUser") != null) {
            return "redirect:/dashboard";
        }
        return "login";
    }

    @PostMapping("/login")
    public String handleLogin(
            @RequestParam String email,
            @RequestParam String password,
            HttpSession session,
            Model model) {
        try {
            String cleanEmail = email != null ? email.trim() : "";
            User user = hospitalService.authenticate(cleanEmail, password);
            session.setAttribute("loggedInUser", user);
            return "redirect:/dashboard";
        } catch (Exception ex) {
            String message = (ex.getMessage() != null && !ex.getMessage().isBlank())
                    ? ex.getMessage()
                    : "Invalid email or password.";
            model.addAttribute("error", message);
            model.addAttribute("email", email);
            return "login";
        }
    }

    @GetMapping("/register")
    public String registerPage(HttpSession session) {
        if (session.getAttribute("loggedInUser") != null) {
            return "redirect:/dashboard";
        }
        return "register";
    }

    @PostMapping("/register")
    public String handleRegister(
            @ModelAttribute User user,
            @RequestParam(name = "patientName", required = false) String patientName,
            @RequestParam(name = "confirmPassword", required = false) String confirmPassword,
            Model model) {
        try {
            if ((user.getFullName() == null || user.getFullName().isBlank())
                    && patientName != null && !patientName.isBlank()) {
                user.setFullName(patientName.trim());
            } else if (user.getFullName() != null) {
                user.setFullName(user.getFullName().trim());
            }

            if (user.getEmail() != null) {
                user.setEmail(user.getEmail().trim());
            }

            if (user.getPhone() != null) {
                user.setPhone(user.getPhone().trim());
            }

            user.setRole("PATIENT");

            if (confirmPassword != null && !confirmPassword.isBlank()
                    && user.getPassword() != null && !user.getPassword().equals(confirmPassword)) {
                throw new IllegalArgumentException("Passwords do not match.");
            }

            hospitalService.registerUser(user);
            model.addAttribute("message", "Registration successful. Please log in.");
            model.addAttribute("email", user.getEmail());
            return "login";
        } catch (Exception ex) {
            String message = (ex.getMessage() != null && !ex.getMessage().isBlank())
                    ? ex.getMessage()
                    : "Registration failed. Please check your details and try again.";
            model.addAttribute("error", message);
            model.addAttribute("fullName", user.getFullName());
            model.addAttribute("email", user.getEmail());
            model.addAttribute("phone", user.getPhone());
            return "register";
        }
    }

    @GetMapping("/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    @GetMapping("/dashboard")
    public String dashboard(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        populateRoleModel(user, model);
        model.addAttribute("appointments", hospitalService.getAppointmentsForUser(user));
        model.addAttribute("doctorsCount", hospitalService.getAllDoctors(null).size());
        return "dashboard";
    }

    @GetMapping("/doctors")
    public String doctorsPage(
            @RequestParam(required = false) String specialization,
            HttpSession session,
            Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        populateRoleModel(user, model);
        model.addAttribute("doctors", hospitalService.getAllDoctors(specialization));
        model.addAttribute("specialization", specialization);
        return "doctors";
    }

    @PostMapping("/doctors")
    public String addDoctor(
            @ModelAttribute Doctor doctor,
            HttpSession session,
            Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        populateRoleModel(user, model);

        if (!isAdmin(user)) {
            model.addAttribute("error", "Only administrators can add doctors.");
            model.addAttribute("doctors", hospitalService.getAllDoctors(null));
            return "doctors";
        }

        try {
            hospitalService.addDoctor(doctor);
            return "redirect:/doctors";
        } catch (Exception ex) {
            String message = (ex.getMessage() != null && !ex.getMessage().isBlank())
                    ? ex.getMessage()
                    : "Unable to save doctor.";
            model.addAttribute("error", message);
            model.addAttribute("doctors", hospitalService.getAllDoctors(null));
            return "doctors";
        }
    }

    @GetMapping("/appointments")
    public String appointmentsPage(HttpSession session, Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        populateRoleModel(user, model);
        model.addAttribute("doctors", hospitalService.getAllDoctors(null));
        model.addAttribute("appointments", hospitalService.getAppointmentsForUser(user));
        return "appointments";
    }

  @PostMapping("/appointments/book")
public String bookAppointment(
        @RequestParam Long doctorId,
        @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.DATE) LocalDate appointmentDate,
        @RequestParam @DateTimeFormat(iso = DateTimeFormat.ISO.TIME) LocalTime appointmentTime,
        @RequestParam(required = false) String reason,
        HttpSession session,
        Model model) {
    User user = (User) session.getAttribute("loggedInUser");
    if (user == null) return "redirect:/login";

    LocalDate today = LocalDate.now();
    if (appointmentDate.isBefore(today)) {
        model.addAttribute("error", "Appointment date cannot be in the past.");
        // Repopulate any model attributes needed by appointments.jsp (e.g. doctors / appointments list)
        return "appointments";
    }

    if (appointmentDate.isEqual(today) && appointmentTime.isBefore(LocalTime.now())) {
        model.addAttribute("error", "Appointment time cannot be in the past for today.");
        return "appointments";
    }

        if (isDoctor(user)) {
            model.addAttribute("error", "Doctors manage appointments rather than booking them as patients.");
        } else {
            try {
                Appointment appt = hospitalService.bookAppointment(
                        user.getId(), doctorId, appointmentDate, appointmentTime, reason
                );
                model.addAttribute("message", "Appointment booked #" + appt.getId());
            } catch (Exception ex) {
                model.addAttribute("error", ex.getMessage());
            }
        }

        populateRoleModel(user, model);
        model.addAttribute("doctors", hospitalService.getAllDoctors(null));
        model.addAttribute("appointments", hospitalService.getAppointmentsForUser(user));
        return "appointments";
    }

    @PostMapping("/appointments/{id}/status")
    public String updateStatus(
            @PathVariable Long id,
            @RequestParam String status,
            HttpSession session,
            Model model) {
        User user = (User) session.getAttribute("loggedInUser");
        if (user == null) return "redirect:/login";

        if (!isDoctor(user) && !isAdmin(user)) {
            model.addAttribute("error", "Only doctors or administrators can update appointment status.");
            populateRoleModel(user, model);
            model.addAttribute("doctors", hospitalService.getAllDoctors(null));
            model.addAttribute("appointments", hospitalService.getAppointmentsForUser(user));
            return "appointments";
        }

        try {
            hospitalService.updateAppointmentStatus(id, status);
        } catch (Exception ex) {
            model.addAttribute("error", ex.getMessage());
            populateRoleModel(user, model);
            model.addAttribute("doctors", hospitalService.getAllDoctors(null));
            model.addAttribute("appointments", hospitalService.getAppointmentsForUser(user));
            return "appointments";
        }

        return "redirect:/appointments";
    }
}
