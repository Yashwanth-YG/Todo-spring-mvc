package com.pentagon;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.ModelAttribute;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.servlet.ModelAndView;

@Controller
public class TaskController2
{
	List<Task> ts=new ArrayList<>();
	  int id=1;
	  
	@PostMapping("/demo")
	  public ModelAndView saveTask(@ModelAttribute Task task) {

	      task.setId(id++);
	      ts.add(task);

	      ModelAndView mv = new ModelAndView("home.jsp");
	      mv.addObject("msg", "Task Added Successfully!");
	      mv.addObject("task", task);


	      return mv;   // Using ModelAndView
	  }
}
