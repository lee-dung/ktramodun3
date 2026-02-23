package modun3.controller;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import modun3.dao.MatBangDAO;
import modun3.model.MatBang;

import java.io.IOException;
import java.time.LocalDate;
import java.time.Period;
import java.time.format.DateTimeFormatter;
import java.util.List;

@WebServlet(name = "MatBangServlet", urlPatterns = {"/mat-bang"})
public class MatBangServlet extends HttpServlet {
    private MatBangDAO matBangDAO;
    private DateTimeFormatter dateFormatter;

    @Override
    public void init() throws ServletException {
        matBangDAO = new MatBangDAO();
        dateFormatter = DateTimeFormatter.ofPattern("dd/MM/yyyy");
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if (action == null) {
            action = "list";
        }

        switch (action) {
            case "add":
                showAddForm(request, response);
                break;
            case "delete":
                deleteMatBang(request, response);
                break;
            case "list":
            default:
                listMatBang(request, response);
                break;
        }
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        String action = request.getParameter("action");

        if ("add".equals(action)) {
            addMatBang(request, response);
        }
    }

    /**
     * Hiển thị danh sách mặt bằng
     */
    private void listMatBang(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Lấy parameters tìm kiếm
        String loaiMatBang = request.getParameter("loaiMatBang");
        String giaMinStr = request.getParameter("giaMin");
        String giaMaxStr = request.getParameter("giaMax");
        String tangStr = request.getParameter("tang");

        Double giaMin = null;
        Double giaMax = null;
        Integer tang = null;

        try {
            if (giaMinStr != null && !giaMinStr.isEmpty()) {
                giaMin = Double.parseDouble(giaMinStr);
            }
            if (giaMaxStr != null && !giaMaxStr.isEmpty()) {
                giaMax = Double.parseDouble(giaMaxStr);
            }
            if (tangStr != null && !tangStr.isEmpty()) {
                tang = Integer.parseInt(tangStr);
            }
        } catch (NumberFormatException e) {
            // Ignore parsing errors
        }

        // Lấy danh sách mặt bằng
        List<MatBang> matBangList;
        if ((loaiMatBang != null && !loaiMatBang.isEmpty()) ||
                (giaMin != null && giaMax != null) ||
                (tang != null && tang > 0)) {
            // Tìm kiếm
            matBangList = matBangDAO.searchMatBang(loaiMatBang, giaMin, giaMax, tang);
        } else {
            // Lấy tất cả
            matBangList = matBangDAO.getAllMatBang();
        }

        // Set attributes
        request.setAttribute("matBangList", matBangList);
        request.setAttribute("loaiMatBang", loaiMatBang);
        request.setAttribute("giaMin", giaMin);
        request.setAttribute("giaMax", giaMax);
        request.setAttribute("tang", tang);

        // Forward to JSP
        request.getRequestDispatcher("/mat-bang/list.jsp").forward(request, response);
    }

    /**
     * Hiển thị form thêm mới
     */
    private void showAddForm(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        request.getRequestDispatcher("/mat-bang/add.jsp").forward(request, response);
    }

    /**
     * Xử lý thêm mới mặt bằng
     */
    private void addMatBang(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        // Set encoding
        request.setCharacterEncoding("UTF-8");
        response.setCharacterEncoding("UTF-8");

        try {
            // Lấy parameters
            String maMatBang = request.getParameter("maMatBang");
            String trangThai = request.getParameter("trangThai");
            Double dienTich = Double.parseDouble(request.getParameter("dienTich"));
            Integer tang = Integer.parseInt(request.getParameter("tang"));
            String loaiMatBang = request.getParameter("loaiMatBang");
            Double giaTien = Double.parseDouble(request.getParameter("giaTien"));
            String ngayBatDauStr = request.getParameter("ngayBatDau");
            String ngayKetThucStr = request.getParameter("ngayKetThuc");

            // Parse dates
            LocalDate ngayBatDau = LocalDate.parse(ngayBatDauStr, dateFormatter);
            LocalDate ngayKetThuc = LocalDate.parse(ngayKetThucStr, dateFormatter);

            // Tạo object MatBang
            MatBang matBang = new MatBang(maMatBang, trangThai, dienTich, tang,
                    loaiMatBang, giaTien, ngayBatDau, ngayKetThuc);

            // Thêm vào database
            matBangDAO.addMatBang(matBang);

            // Success message
            request.getSession().setAttribute("successMessage", "Thêm mới mặt bằng thành công!");

            // Redirect to list
            response.sendRedirect(request.getContextPath() + "/mat-bang?action=list");

        } catch (Exception e) {
            // Error message
            request.setAttribute("errorMessage", e.getMessage());

            // Maintain form data
            request.setAttribute("maMatBang", request.getParameter("maMatBang"));
            request.setAttribute("trangThai", request.getParameter("trangThai"));
            request.setAttribute("dienTich", request.getParameter("dienTich"));
            request.setAttribute("tang", request.getParameter("tang"));
            request.setAttribute("loaiMatBang", request.getParameter("loaiMatBang"));
            request.setAttribute("giaTien", request.getParameter("giaTien"));
            request.setAttribute("ngayBatDau", request.getParameter("ngayBatDau"));
            request.setAttribute("ngayKetThuc", request.getParameter("ngayKetThuc"));

            // Forward back to form
            request.getRequestDispatcher("/mat-bang/add.jsp").forward(request, response);
        }
    }

    /**
     * Xóa mặt bằng
     */
    private void deleteMatBang(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {
            int id = Integer.parseInt(request.getParameter("id"));

            if (matBangDAO.deleteMatBang(id)) {
                request.getSession().setAttribute("successMessage", "Xóa mặt bằng thành công!");
            } else {
                request.getSession().setAttribute("errorMessage", "Không thể xóa mặt bằng!");
            }
        } catch (Exception e) {
            request.getSession().setAttribute("errorMessage",
                    "Đã xảy ra lỗi khi xóa mặt bằng: " + e.getMessage());
        }

        // Redirect to list
        response.sendRedirect(request.getContextPath() + "/mat-bang?action=list");
    }
}
