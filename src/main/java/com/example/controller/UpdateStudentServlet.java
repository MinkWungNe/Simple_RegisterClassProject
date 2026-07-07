package com.example.controller;

import com.example.dao.StudentDAO;
import com.example.model.Student;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import java.io.IOException;

@WebServlet("/update")
public class UpdateStudentServlet extends HttpServlet {
    private StudentDAO studentDAO;

    @Override
    public void init() throws ServletException {
        studentDAO = new StudentDAO();
    }

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        String idStr = req.getParameter("id");
        if (idStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                Student student = studentDAO.getStudentById(id);
                if (student != null) {
                    req.setAttribute("student", student);
                    req.getRequestDispatcher("/WEB-INF/views/update.jsp").forward(req, resp);
                    return;
                }
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        resp.sendRedirect(req.getContextPath() + "/student");
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        req.setCharacterEncoding("UTF-8");
        String idStr = req.getParameter("id");
        String sname = req.getParameter("sname");
        String course = req.getParameter("course");
        String feeStr = req.getParameter("fce"); // Matches input name 'fce' in the form

        if (idStr != null && sname != null && course != null && feeStr != null) {
            try {
                int id = Integer.parseInt(idStr);
                double fee = Double.parseDouble(feeStr);
                Student student = new Student(id, sname, course, fee);
                studentDAO.updateStudent(student);
            } catch (NumberFormatException e) {
                e.printStackTrace();
            }
        }
        resp.sendRedirect(req.getContextPath() + "/student");
    }
}
