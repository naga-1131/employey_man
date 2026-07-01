package com.mits.controler;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.servlet.ModelAndView;
import jakarta.servlet.http.HttpSession;

import com.mits.model.Emp;
import com.mits.service.Empservice;

@Controller
public class Empcontroller {

    @Autowired
    private Empservice service;

    @RequestMapping("/save")
    public ModelAndView save(@ModelAttribute Emp e) {
        Emp e1 = service.save(e);
        ModelAndView mav = new ModelAndView("login");
        mav.addObject("msg", "Registration successful! Please login with your credentials.");
        return mav;
    }

    @RequestMapping("/delete")
    public ModelAndView deleteEmployee(@RequestParam int id) {
        service.deleteById(id);
        
        ModelAndView mav = new ModelAndView("viewemps");
        mav.addObject("empList", service.findAll());
        mav.addObject("status", "Employee deleted successfully!");
        return mav;
    }

    @RequestMapping("/emplogin")
    public ModelAndView login(@RequestParam("email") String email, @RequestParam("pass") String pass, HttpSession session) {
        ModelAndView mav;
        
        if (email.equals("admin@gmail.com") && pass.equals("admin")) {
            session.setAttribute("email", email);
            mav = new ModelAndView("admin");
            mav.addObject("msg", "admin page");
        } else {
            boolean status = service.existsByEmailAndPassword(email, pass);
            if (status) {
                session.setAttribute("email", email);
                Emp employeeData = service.findByEmail(email);
                mav = new ModelAndView("viewprofile");
                mav.addObject("employee", employeeData); 
            } else {
                mav = new ModelAndView("login");
                mav.addObject("status", "Invalid Credentials");
            }
        }
        return mav;
    }
    @RequestMapping("/findByEmail")
    public ModelAndView findByEmail(HttpSession session) {
        String email = (String) session.getAttribute("email");
        Emp employeeData = service.findByEmail(email);
        ModelAndView mav = new ModelAndView("viewprofile");
        mav.addObject("employee", employeeData);
        
        return mav;
    }
    @RequestMapping("/view")
    public ModelAndView view(@RequestParam("email") String email) {
        Emp employeeData = service.findByEmail(email);
        ModelAndView mav = new ModelAndView("viewprofile");
        mav.addObject("employee", employeeData);
        return mav;
    }
    
    @RequestMapping("/search")
    public ModelAndView search(@RequestParam(defaultValue = "") String email) {
        ModelAndView mav = new ModelAndView("search");
        
        if (email.trim().isEmpty()) {
            return mav;
        }
        
        Emp employeeData = service.findByEmail(email.trim());
        
        if (employeeData != null) {
            mav.addObject("employee", employeeData);
        } else {
            mav.addObject("status", "No employee found with email: " + email);
        }
        
        return mav;
    }

    @RequestMapping("/edit")
    public ModelAndView showEditPage(
            @RequestParam("id") int id,
            @RequestParam("name") String name,
            @RequestParam("email") String email,
            @RequestParam("password") String password,
            @RequestParam("age") int age,
            @RequestParam("gender") String gender,
            @RequestParam("mobile") String mobile,
            @RequestParam("department") String department,
            @RequestParam("address") String address) {
            
        ModelAndView mav = new ModelAndView("edit"); 
        return mav;
    }

    @RequestMapping("/edituser")
    public ModelAndView editUser(@ModelAttribute Emp employee) {
        service.save(employee); 
        
        ModelAndView mav = new ModelAndView("viewemps");
        java.util.List<Emp> currentEmployees = service.findAll();
        
        mav.addObject("empList", currentEmployees);
        mav.addObject("status", "Employee updated successfully!");
        return mav;
    }

    @RequestMapping("/findAll")
    public ModelAndView findAll() {
        ModelAndView mav = new ModelAndView("viewemps");
        java.util.List<Emp> list = service.findAll();
        mav.addObject("empList", list);
        return mav;
    }

    @RequestMapping("/")
    public String display() {
        return "index";
    }

    @RequestMapping("/login")
    public String login() {
        return "login";
    }

    @RequestMapping("/register")
    public String register() {
        return "register";
    }

    @RequestMapping("/aboutus")
    public String aboutus() {
        return "aboutus";
    }

    @RequestMapping("/emplogout")
    public String emplogout(HttpSession session) {
        session.invalidate();
        return "redirect:/login";
    }

    @RequestMapping("/index")
    public String home() {
        return "index";
    }

    @RequestMapping("/contactus")
    public String contactus() {
        return "contactus";
    }

    @RequestMapping("/admin")
    public String admin() {
        return "admin";
    }

    @RequestMapping("/employee")
    public String employee() {
        return "employee";
    }
}