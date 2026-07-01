package com.mits.repository;

import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import com.mits.model.Emp;


@Repository
public interface Emprepository extends JpaRepository<Emp,Integer>{

	public boolean existsByEmailAndPassword(String email,String password);
	
	
	public Emp findByEmail(String email);
	
}
