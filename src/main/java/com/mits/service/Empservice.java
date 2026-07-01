package com.mits.service;


import java.util.List;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import com.mits.model.Emp;
import com.mits.repository.Emprepository;

@Service
public class Empservice {
	@Autowired
	private Emprepository remp;
	
	
	void deleat(Emp id)
	{
		remp.delete(id);
	}


	public Emp save(Emp e) {
		
	return	remp.save(e);
	}


	public boolean existsByEmailAndPassword(String email, String pass) {
		//return existsByEmailAndPassword(email,pass);
		return remp.existsByEmailAndPassword(email, pass);
	}

	public Emp findByEmail(String email) {
        return remp.findByEmail(email);
    }
	
	public List<Emp> findAll() {
	    return remp.findAll();
	}


	public void deleteById(int id) {
		remp.deleteById(id);
		
	}


//@RequestMapping("editStudent")
//	public Student updatest(Integer id) {
//
//	    Optional<Student> s = repo.findById(id);
//		
//		return repo.findById(id).orElse(null);
//	}

}
