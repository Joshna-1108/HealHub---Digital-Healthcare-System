package com.mvc.controller;

import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;

import com.mvc.model.Patient;
import com.mvc.service.PatientService;

import jakarta.servlet.http.HttpSession;

@Controller
public class PatientController {

	private PatientService service;
	public PatientController(PatientService service) {
		super();
		this.service = service;
	}
	
	@RequestMapping("register")
	public ModelAndView registerPatient(@ModelAttribute Patient patient ) {
		Patient p = service.registerPatient(patient);
		ModelAndView mv = new ModelAndView("register.jsp");
		if(p != null) {
			mv.addObject("status","Registered succesfully...");
		}else{
			mv.addObject("status","Error in registration...");
		}
		return mv;
		
	}
	
	@RequestMapping("/login")
	public ModelAndView login(@RequestParam String email, @RequestParam String password, HttpSession session) {
		ModelAndView mv;
		if(email.equals("admin@healthcare.com") && password.equals("admin@123")) {
			mv = new ModelAndView("admin.jsp");
			session.setAttribute("email", email);
		}else{
			Patient p = service.login(email,password);
			if(p.getId() != 0) {
				mv = new ModelAndView("patient.jsp");
				session.setAttribute("email", email);
			}else {
				mv = new ModelAndView("login.jsp");
				mv.addObject("status", "Invalid login credentials..");
			}
		}
		return mv;
	}
	
	@RequestMapping("/viewpatients")
	public ModelAndView viewAllPatients() {
		List<Patient> patientList =  service.viewAllPatients();
		ModelAndView mv = new ModelAndView("viewpatients.jsp");
		mv.addObject("patientList", patientList);
		return mv;
	}
	
	@RequestMapping("/findByEmail")
	public ModelAndView searchPatient(@RequestParam String email) {
		Patient p = service.searchPatient(email);
		ModelAndView mv;
		if(p.getId() != 0) {
			mv = new ModelAndView("viewpatient.jsp");
			mv.addObject("patient",p);
		}else {
			mv = new ModelAndView("search.jsp");
			mv.addObject("status", "Patient not foound..Enter valid email..");
		}
		
		return mv;
	}
	
	@RequestMapping("/edituser")
	public ModelAndView updatePatient(@ModelAttribute Patient patient) {
		Patient p = service.searchPatient(patient.getEmail());
		patient.setPassword(p.getPassword());
		service.registerPatient(patient);
		ModelAndView mv = new ModelAndView("viewpatients");
		return mv;
	}
	
	@RequestMapping("/delete")
	public ModelAndView deletePatient(@RequestParam int id) {
		service.deletePatient(id);
		ModelAndView mv = new ModelAndView("viewpatients");
		return mv;
	}
	
	@RequestMapping("/logout")
	public ModelAndView logout(HttpSession session) {
		session.invalidate();
		ModelAndView mv = new ModelAndView("index.jsp");
		return mv;
	}
	
	@RequestMapping("/viewprofile")
	public ModelAndView viewProfile(HttpSession session) {
		String email = (String)session.getAttribute("email");
		Patient patient = service.searchPatient(email);
		ModelAndView mv = new ModelAndView("viewprofile.jsp"); 
		mv.addObject("patient", patient);
		return mv;
	}
	
}
