package cn.lynu.controller;

import java.util.ArrayList;
import java.util.List;
import java.util.UUID;

import cn.lynu.util.Utils;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.servlet.ModelAndView;

import cn.lynu.mapper.ClassInfoMapper;
import cn.lynu.mapper.DeptMapper;
import cn.lynu.mapper.StudentMapper;
import cn.lynu.mapper.TeacherMapper;
import cn.lynu.mapper.UserMapper;
import cn.lynu.model.Dept;
import cn.lynu.model.DeptExample;
import cn.lynu.model.Student;
import cn.lynu.model.StudentExample;
import cn.lynu.model.UserExample;
import cn.lynu.model.StudentExample.Criteria;
import cn.lynu.model.Teacher;
import cn.lynu.model.TeacherExample;
import cn.lynu.model.User;
import cn.lynu.util.PagingVO;

@Controller
@RequestMapping("/admin")
public class AdminController {
	@Autowired
	StudentMapper studentMapper;

	@Autowired
	TeacherMapper teacherMapper;
	@Autowired
	ClassInfoMapper classInfoMapper;
	@Autowired
	DeptMapper deptMapper;
	@Autowired
	UserMapper userMapper;
	@RequestMapping("/showStudent")
	public ModelAndView showStudent(ModelAndView model, Integer page) throws Exception {
		//页码对象
		//设置总页数
		int size = 8;
		if(page == null) {
			page = 1;
		}
		List<Student> students = new ArrayList<>();
		students = studentMapper.selectByExample(new StudentExample());
		int pagesize = getPageSize(students, size);
		students = getList(students, page, size);
		if(page<=0) {
			page = 1;
		}
		if(page>=pagesize) {
			page = pagesize;
		}
		for(Student student:students) {
			User user = userMapper.selectByPrimaryKey(student.getUserId());
			if(user.getUserGender() == 1) {
				user.setSex("男");
			}else {
				user.setSex("女");
			}
			student.setUser(user);
			student.setTeacher(teacherMapper.findTeacherByTeacherId(student.getTeacherId()));;
		}
		model.addObject("students", students);
		model.addObject("pagesize", pagesize);
		model.addObject("nowpage", page);
		model.setViewName("/admin/showStudent.jsp");
		return model;
	}
	 
	
	@RequestMapping("/editStudent")
	public ModelAndView editStudent(ModelAndView model, String id) throws Exception {
		Student student = studentMapper.selectByPrimaryKey(id);
		User user = userMapper.selectByPrimaryKey(student.getUserId());
		if(user.getUserGender() == 1) {
			user.setSex("男");
		}else {
			user.setSex("女");
		}
		student.setUser(user);
		model.addObject("student", student);
		model.setViewName("/admin/editStudent.jsp");
		return model;
	}
	@RequestMapping("/editStudentCommit")
	public ModelAndView editStudentCommit(ModelAndView model, User user, String sid) throws Exception {
		UserExample userExample = new UserExample();
		cn.lynu.model.UserExample.Criteria criteria = userExample.createCriteria();
		criteria.andUserIdEqualTo(user.getUserId());
		userMapper.updateByExampleSelective(user, userExample);
		user = userMapper.selectByPrimaryKey(user.getUserId());
		if(user.getUserGender() == 1) {
			user.setSex("男");
		}else {
			user.setSex("女");
		}
		Student student = studentMapper.selectByPrimaryKey(sid);
		student.setUser(user);
		model.addObject("student", student);
		model.setViewName("/admin/editStudent.jsp");
		return model;
	}
	
	@RequestMapping("/removeStudent")
	public ModelAndView removeStudent(ModelAndView model, String id) throws Exception {
		Student student = studentMapper.selectByPrimaryKey(id);
		studentMapper.deleteByPrimaryKey(id);
		userMapper.deleteByPrimaryKey(student.getUserId());
		int size = 8;
		int page = 1;
		List<Student> students = new ArrayList<>();
		students = studentMapper.selectByExample(new StudentExample());
		int pagesize = getPageSize(students, size);
		students = getList(students, page, size);
		if(page<=0) {
			page = 1;
		}
		if(page>=pagesize) {
			page = pagesize;
		}
		for(Student dbStudent:students) {
			User user = userMapper.selectByPrimaryKey(dbStudent.getUserId());
			if(user.getUserGender() == 1) {
				user.setSex("男");
			}else {
				user.setSex("女");
			}
			dbStudent.setUser(user);
			dbStudent.setTeacher(teacherMapper.findTeacherByTeacherId(dbStudent.getTeacherId()));;
		}
		model.addObject("students", students);
		model.addObject("pagesize", pagesize);
		model.addObject("nowpage", page);
		model.setViewName("/admin/showStudent.jsp");
		return model;
	}

	// 添加学生
	@RequestMapping("/addStudentCommit")
	public ModelAndView addStudentCommit(ModelAndView model, User addUser, String sid) throws Exception {
		addUser.setUserPassword(Utils.md5(java.util.UUID.randomUUID().toString()));
		addUser.setUserId(UUID.randomUUID().toString().replaceAll("-", ""));
		addUser.setUserRoles(2);
		userMapper.insertSelective(addUser);
		Student addStudent = new Student();
		addStudent.setClassId(1);
		addStudent.setClassInfo(classInfoMapper.selectByPrimaryKey(1));
		addStudent.setStudentId(UUID.randomUUID().toString().replaceAll("-", ""));
		addStudent.setUserId(addUser.getUserId());
		studentMapper.insertSelective(addStudent);
		int page = 1;
		//页码对象
		//设置总页数
		int size = 8;
		 
		List<Student> students = new ArrayList<>();
		students = studentMapper.selectByExample(new StudentExample());
		int pagesize = getPageSize(students, size);
		students = getList(students, page, size);
		if(page<=0) {
			page = 1;
		}
		if(page>=pagesize) {
			page = pagesize;
		}
		for(Student student:students) {
			User user = userMapper.selectByPrimaryKey(student.getUserId());
			if(user.getUserGender() == 1) {
				user.setSex("男");
			}else {
				user.setSex("女");
			}
			student.setUser(user);
			student.setTeacher(teacherMapper.findTeacherByTeacherId(student.getTeacherId()));;
		}
		model.addObject("students", students);
		model.addObject("pagesize", pagesize);
		model.addObject("nowpage", page);
		model.setViewName("/admin/showStudent.jsp");
		return model;
	}

	@RequestMapping("/showTeacher")
	public ModelAndView showTeacher(ModelAndView model, Integer page) throws Exception {
		//页码对象
		//设置总页数
		int size = 8;
		if(page == null) {
			page = 1;
		}
		List<Teacher> teachers = new ArrayList<>();
		teachers = teacherMapper.selectByExample(new TeacherExample());
		int pagesize = getTeacherPageSize(teachers, size);
		teachers = getTeacherList(teachers, page, size);
		if(page<=0) {
			page = 1;
		}
		if(page>=pagesize) {
			page = pagesize;
		}
		for(Teacher teacher:teachers) {
			User user = userMapper.selectByPrimaryKey(teacher.getUserId());
			if(user.getUserGender() == 1) {
				user.setSex("男");
			}else {
				user.setSex("女");
			}
			teacher.setUser(user);
 		}
		model.addObject("teachers", teachers);
		model.addObject("pagesize", pagesize);
		model.addObject("nowpage", page);
		model.setViewName("/admin/showTeacher.jsp");
		return model;
	}
	 
	
	@RequestMapping("/editTeacher")
	public ModelAndView editTeacher(ModelAndView model, String id) throws Exception {
		Teacher teacher = teacherMapper.selectByPrimaryKey(id);
		User user = userMapper.selectByPrimaryKey(teacher.getUserId());
		if(user.getUserGender() == 1) {
			user.setSex("男");
		}else {
			user.setSex("女");
		}
		teacher.setUser(user);
		model.addObject("teacher", teacher);
		model.setViewName("/admin/editTeacher.jsp");
		List<Dept> list = deptMapper.selectByExample(new DeptExample());
		model.addObject("depts", list);
		model.setViewName("/admin/editTeacher.jsp");
		return model;
	}
	@RequestMapping("/editTeacherCommit")
	public ModelAndView editTeacherCommit(ModelAndView model, User user, String sid, String desc, String zhic, int shiyanshi) throws Exception {
		UserExample userExample = new UserExample();
		cn.lynu.model.UserExample.Criteria criteria = userExample.createCriteria();
		criteria.andUserIdEqualTo(user.getUserId());
		userMapper.updateByExampleSelective(user, userExample);
		user = userMapper.selectByPrimaryKey(user.getUserId());
		if(user.getUserGender() == 1) {
			user.setSex("男");
		}else {
			user.setSex("女");
		}
		Teacher teacher = teacherMapper.selectByPrimaryKey(sid);
		teacher.setZhicheng(zhic);
		teacher.setTeacherDescribe(desc);
		teacher.setDeptId(shiyanshi);
		teacher.setDept(deptMapper.selectByPrimaryKey(shiyanshi));
		teacher.setUser(user);
		teacherMapper.updateByPrimaryKeySelective(teacher);
		model.addObject("teacher", teacher);
		List<Dept> list = deptMapper.selectByExample(new DeptExample());
		model.addObject("depts", list);
		model.setViewName("/admin/editTeacher.jsp");
		return model;
	}
	
	@RequestMapping("/removeTeacher")
	public ModelAndView removeTeacher(ModelAndView model, String id) throws Exception {
		Teacher teacher = teacherMapper.selectByPrimaryKey(id);
		teacherMapper.deleteByPrimaryKey(id);
		userMapper.deleteByPrimaryKey(teacher.getUserId());
		int size = 8;
		int page = 1;
		List<Teacher> teachers = new ArrayList<>();
		teachers = teacherMapper.selectByExample(new TeacherExample());
		int pagesize = getTeacherPageSize(teachers, size);
		teachers = getTeacherList(teachers, page, size);
		if(page<=0) {
			page = 1;
		}
		if(page>=pagesize) {
			page = pagesize;
		}
		for(Teacher dbTeacher:teachers) {
			User user = userMapper.selectByPrimaryKey(dbTeacher.getUserId());
			if(user.getUserGender() == 1) {
				user.setSex("男");
			}else {
				user.setSex("女");
			}
			dbTeacher.setUser(user);
		}
		model.addObject("teachers", teachers);
		model.addObject("pagesize", pagesize);
		model.addObject("nowpage", page);
		List<Dept> list = deptMapper.selectByExample(new DeptExample());
		model.addObject("depts", list);
		model.setViewName("/admin/showTeacher.jsp");
		return model;
	}

	// 添加教师信息
	@RequestMapping("/addTeacherCommit")
	public ModelAndView addTeacherCommit(ModelAndView model, User addUser, String sid, String desc, String zhic, int shiyanshi) throws Exception {
		addUser.setUserPassword(Utils.md5(java.util.UUID.randomUUID().toString()));
		addUser.setUserId(UUID.randomUUID().toString().replaceAll("-", ""));
		addUser.setUserRoles(1);
		userMapper.insertSelective(addUser);
		Teacher addTeacher = new Teacher();
		addTeacher.setZhicheng(zhic);
		addTeacher.setTeacherDescribe(desc);
		addTeacher.setDeptId(shiyanshi);
		addTeacher.setTeacherId(UUID.randomUUID().toString().replaceAll("-", ""));
		addTeacher.setUserId(addUser.getUserId());
		teacherMapper.insertSelective(addTeacher);
		int page = 1;
		//页码对象
		//设置总页数
		int size = 8;
		 
		List<Teacher> teachers = new ArrayList<>();
		teachers = teacherMapper.selectByExample(new TeacherExample());
		int pagesize = getTeacherPageSize(teachers, size);
		teachers = getTeacherList(teachers, page, size);
		if(page<=0) {
			page = 1;
		}
		if(page>=pagesize) {
			page = pagesize;
		}
		for(Teacher teacher:teachers) {
			User user = userMapper.selectByPrimaryKey(teacher.getUserId());
			if(user.getUserGender() == 1) {
				user.setSex("男");
			}else {
				user.setSex("女");
			}
			teacher.setUser(user);
 		}
		model.addObject("teachers", teachers);
		model.addObject("pagesize", pagesize);
		model.addObject("nowpage", page);
		model.setViewName("/admin/showTeacher.jsp");
		return model;
	}
	
	@RequestMapping("/addTeacher")
	public ModelAndView addTeacher(ModelAndView model) throws Exception {
		
		List<Dept> list = deptMapper.selectByExample(new DeptExample());
		model.addObject("depts", list);
	 
		model.setViewName("/admin/addTeacher.jsp");
		return model;
	}
	
	@RequestMapping("/logout")
	public String logout(ModelAndView model) throws Exception {

		return "../login.html";
	}
	static List<Student> getList(List<Student> list,int page,int size){
		int end = 0;
		int pages = list.size()/size + 1;
		if(page>pages) {
			page = pages - 1;
		}
		if(page < 1) {
			page = 1;
		}
		if(page*size>list.size()) {
			end = list.size();
		}else {
			end = page*size;
		}

		return list.subList((page-1)*size, end);
	}

	static int getPageSize(List<Student> list,int size) {
		if(list.size() % size == 0) {
			return list.size()/size;
		}else {
			return list.size()/size + 1;
		}

	}
	
	static List<Teacher> getTeacherList(List<Teacher> list,int page,int size){
		int end = 0;
		int pages = list.size()/size + 1;
		if(page>pages) {
			page = pages - 1;
		}
		if(page < 1) {
			page = 1;
		}
		if(page*size>list.size()) {
			end = list.size();
		}else {
			end = page*size;
		}

		return list.subList((page-1)*size, end);
	}

	static int getTeacherPageSize(List<Teacher> list,int size) {
		if(list.size() % size == 0) {
			return list.size()/size;
		}else {
			return list.size()/size + 1;
		}

	}
}
