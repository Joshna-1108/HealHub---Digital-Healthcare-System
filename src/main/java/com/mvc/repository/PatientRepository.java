package com.mvc.repository;

import java.util.Optional;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;
import com.mvc.model.Patient;

@Repository
public interface PatientRepository extends JpaRepository<Patient, Integer> {

	public Optional<Patient> findByEmailAndPassword(String email, String password);
	
	public Optional<Patient> findByEmail(String email);
}
