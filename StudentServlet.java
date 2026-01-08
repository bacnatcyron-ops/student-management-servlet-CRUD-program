package com.student.controller;

import com.student.dao.StudentDAO;
import com.student.model.Student;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/StudentServlet")
public class StudentServlet extends HttpServlet {
    private StudentDAO studentDAO;
    
    @Override
    public void init() {
        studentDAO = new StudentDAO();
    }
    
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        if (action == null) {
            listStudents(request, response);
            return;
        }
        
        try {
            switch (action) {
                case "new":
                    showNewForm(request, response);
                    break;
                case "edit":
                    showEditForm(request, response);
                    break;
                case "delete":
                    deleteStudent(request, response);
                    break;
                case "deleted":
                    showDeletedStudents(request, response);
                    break;
                case "restore":
                    restoreStudent(request, response);
                    break;
                case "search":
                    searchStudents(request, response);
                    break;
                default:
                    listStudents(request, response);
                    break;
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
    
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        
        String action = request.getParameter("action");
        
        try {
            if ("insert".equals(action)) {
                insertStudent(request, response);
            } else if ("update".equals(action)) {
                updateStudent(request, response);
            } else {
                listStudents(request, response);
            }
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
    
    private void listStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> students = studentDAO.getAllStudents();
        request.setAttribute("students", students);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
    
    private void showDeletedStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        List<Student> deletedStudents = studentDAO.getDeletedStudents();
        request.setAttribute("deletedStudents", deletedStudents);
        request.setAttribute("showDeleted", true);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
    
    private void showNewForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        request.getRequestDispatcher("add-student.jsp").forward(request, response);
    }
    
    private void showEditForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        Student student = studentDAO.getStudentById(id);
        request.setAttribute("student", student);
        request.getRequestDispatcher("edit-student.jsp").forward(request, response);
    }
    
    private void insertStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        String name = request.getParameter("name");
        String course = request.getParameter("course");
        String email = request.getParameter("email");
        
        // Create student
        Student newStudent = new Student(name, course, email);
        studentDAO.addStudent(newStudent);
        response.sendRedirect("StudentServlet");
    }
    
    private void updateStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        String name = request.getParameter("name");
        String course = request.getParameter("course");
        String email = request.getParameter("email");
        
        // Create student
        Student student = new Student();
        student.setId(id);
        student.setName(name);
        student.setCourse(course);
        student.setEmail(email);
        
        studentDAO.updateStudent(student);
        response.sendRedirect("StudentServlet");
    }
    
    private void deleteStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        studentDAO.deleteStudent(id);
        response.sendRedirect("StudentServlet");
    }
    
    private void restoreStudent(HttpServletRequest request, HttpServletResponse response)
            throws IOException {
        int id = Integer.parseInt(request.getParameter("id"));
        studentDAO.restoreStudent(id);
        response.sendRedirect("StudentServlet?action=deleted");
    }
    
    private void searchStudents(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String keyword = request.getParameter("keyword");
        List<Student> students = studentDAO.searchStudents(keyword);
        request.setAttribute("students", students);
        request.setAttribute("searchKeyword", keyword);
        request.getRequestDispatcher("index.jsp").forward(request, response);
    }
}