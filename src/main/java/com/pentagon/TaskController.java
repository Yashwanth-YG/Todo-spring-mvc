package com.pentagon;

import java.util.ArrayList;
import java.util.List;

import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.ui.ModelMap;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.PostMapping;
import org.springframework.web.bind.annotation.RequestParam;

@Controller
public class TaskController
{
  List<Task> ts=new ArrayList<>();
  int id=1;
  
  @GetMapping("/")
  public String showForm() {
      return "form";
  }
  
  
  @PostMapping("/save")
  public String view(@RequestParam String name,@RequestParam String description,Model m)
  {
	  Task t = new Task(id, name, description); // create object

	    ts.add(t);   // add into list
	  m.addAttribute("id",id++);
	  m.addAttribute("tit",name);
	  m.addAttribute("desc",description);
	  
	  
	  return "redirect:/test";
  }
  
  @GetMapping("/test")
  public String viewModel(ModelMap m)
  {
		  m.addAttribute("tasks", ts); 
		  return "index.jsp";
  }
  
  @PostMapping("/sample")
  public String mp(@RequestParam String name,@RequestParam String description,ModelMap m)
  {
	  m.put("id",id++);
	  m.put("tit",name);
	  m.put("desc",description);
	  return "succes.jsp";
  }
  
  @GetMapping("/delete")
  public String deleteTask(@RequestParam int id) {

      ts.removeIf(task -> task.getId() == id);

      return "redirect:/test";
  }
}
  
 

  

