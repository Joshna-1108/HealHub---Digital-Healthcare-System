package com.mvc.service;

import java.util.List;

import org.springframework.stereotype.Service;

import com.mvc.model.Patient;
import com.mvc.repository.PatientRepository;

@Service
public class PatientService {

	private PatientRepository repository;
	public PatientService(PatientRepository repository) {
		super();
		this.repository = repository;
	}
	
	public Patient registerPatient(Patient patient) {

		return repository.save(patient);
	}

	public Patient login(String email, String password) {
		return repository.findByEmailAndPassword(email, password).orElse(new Patient());
	}

	public List<Patient> viewAllPatients() {
		return repository.findAll();
	}

	public Patient searchPatient(String email) {
		return repository.findByEmail(email).orElse(new Patient());
	}

	public void deletePatient(int id) {
		repository.deleteById(id);	
	}
	
	
	
}
