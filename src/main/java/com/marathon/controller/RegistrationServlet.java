package com.marathon.controller;

import com.marathon.dao.MarathonRunnerDAO;
import com.marathon.dao.MarathonRunnerDAOImpl;
import com.marathon.model.MarathonRunner;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.List;

@WebServlet("/registration/*")
public class RegistrationServlet extends HttpServlet {

    private MarathonRunnerDAO dao = new MarathonRunnerDAOImpl();

    @Override
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String pathInfo = req.getPathInfo();
        if (pathInfo == null || pathInfo.equals("/")) {
            // list all
            List<MarathonRunner> list = dao.findAll();
            req.setAttribute("runners", list);
            req.getRequestDispatcher("/WEB-INF/views/list.jsp").forward(req, resp);
        } else if (pathInfo.equals("/add")) {
            req.getRequestDispatcher("/WEB-INF/views/add.jsp").forward(req, resp);
        } else if (pathInfo.startsWith("/edit/")) {
            int id = Integer.parseInt(pathInfo.substring(6));
            MarathonRunner runner = dao.findById(id);
            req.setAttribute("runner", runner);
            req.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(req, resp);
        } else if (pathInfo.startsWith("/detail/")) {
            int id = Integer.parseInt(pathInfo.substring(8));
            MarathonRunner runner = dao.findById(id);
            req.setAttribute("runner", runner);
            req.getRequestDispatcher("/WEB-INF/views/detail.jsp").forward(req, resp);
        } else if (pathInfo.startsWith("/delete/")) {
            int id = Integer.parseInt(pathInfo.substring(8));
            dao.delete(id);
            resp.sendRedirect(req.getContextPath() + "/registration/");
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String pathInfo = req.getPathInfo();

        if (pathInfo == null || pathInfo.equals("/")) {
            // add new
            String name = req.getParameter("name");
            String studentId = req.getParameter("studentId");
            String phone = req.getParameter("phone");
            String eventCategory = req.getParameter("eventCategory");

            String error = validate(name, studentId, phone);
            if (error != null) {
                req.setAttribute("error", error);
                req.getRequestDispatcher("/WEB-INF/views/add.jsp").forward(req, resp);
                return;
            }

            MarathonRunner runner = new MarathonRunner(name, studentId, phone, eventCategory);
            dao.insert(runner);
            req.setAttribute("message", "注册成功！");
            resp.sendRedirect(req.getContextPath() + "/registration/");
        } else if (pathInfo.equals("/update")) {
            int id = Integer.parseInt(req.getParameter("id"));
            String name = req.getParameter("name");
            String studentId = req.getParameter("studentId");
            String phone = req.getParameter("phone");
            String eventCategory = req.getParameter("eventCategory");
            String status = req.getParameter("status");

            String error = validate(name, studentId, phone);
            if (error != null) {
                MarathonRunner runner = dao.findById(id);
                req.setAttribute("runner", runner);
                req.setAttribute("error", error);
                req.getRequestDispatcher("/WEB-INF/views/edit.jsp").forward(req, resp);
                return;
            }

            MarathonRunner runner = new MarathonRunner(name, studentId, phone, eventCategory);
            runner.setId(id);
            runner.setStatus(status);
            dao.update(runner);
            req.setAttribute("message", "更新成功！");
            resp.sendRedirect(req.getContextPath() + "/registration/");
        } else {
            resp.sendError(HttpServletResponse.SC_NOT_FOUND);
        }
    }

    private String validate(String name, String studentId, String phone) {
        if (name == null || name.trim().isEmpty()) return "姓名不能为空";
        if (studentId == null || studentId.trim().isEmpty()) return "学号不能为空";
        if (phone == null || !phone.matches("\\d{11}")) return "手机号必须为11位数字";
        return null;
    }
}
