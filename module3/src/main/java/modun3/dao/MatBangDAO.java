package modun3.dao;

import modun3.model.MatBang;
import modun3.util.DBContext;

import java.sql.*;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.ArrayList;
import java.util.List;

public class MatBangDAO {
    public List<MatBang> getAllMatBang(){
        List<MatBang> list = new ArrayList<>();
        String sql = "SELECT * FROM mat_bang ORDER BY dien_tich ASC";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql);
             ResultSet rs = ps.executeQuery()) {

            while (rs.next()) {
                list.add(mapResultSetToMatBang(rs));
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public List<MatBang> searchMatBang(String loaiMatBang, Double giaMin, Double giaMax, Integer tang) {
        List<MatBang> list = new ArrayList<>();
        StringBuilder sql = new StringBuilder("SELECT * FROM mat_bang WHERE 1=1");
        List<Object> params = new ArrayList<>();

        if (loaiMatBang != null && !loaiMatBang.isEmpty() && !loaiMatBang.equals("all")) {
            sql.append(" AND loai_mat_bang = ?");
            params.add(loaiMatBang);
        }

        if (giaMin != null && giaMax != null) {
            sql.append(" AND gia_tien BETWEEN ? AND ?");
            params.add(giaMin);
            params.add(giaMax);
        }

        if (tang != null && tang > 0) {
            sql.append(" AND tang = ?");
            params.add(tang);
        }

        sql.append(" ORDER BY dien_tich ASC");

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql.toString())) {


            for (int i = 0; i < params.size(); i++) {
                ps.setObject(i + 1, params.get(i));
            }

            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    list.add(mapResultSetToMatBang(rs));
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return list;
    }

    public boolean addMatBang(MatBang matBang) throws Exception {

        if (existsByMaMatBang(matBang.getMaMatBang())) {
            throw new Exception("Mã mặt bằng vừa thêm đã tồn tại");
        }


        if (!validateDateRange(matBang)) {
            throw new Exception("Ngày bắt đầu phải nhỏ hơn ngày kết thúc ít nhất 6 tháng");
        }

        String sql = "INSERT INTO mat_bang (ma_mat_bang, trang_thai, dien_tich, tang, loai_mat_bang, gia_tien, ngay_bat_dau, ngay_ket_thuc) " +
                "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, matBang.getMaMatBang());
            ps.setString(2, matBang.getTrangThai());
            ps.setDouble(3, matBang.getDienTich());
            ps.setInt(4, matBang.getTang());
            ps.setString(5, matBang.getLoaiMatBang());
            ps.setDouble(6, matBang.getGiaTien());
            ps.setDate(7, Date.valueOf(matBang.getNgayBatDau()));
            ps.setDate(8, Date.valueOf(matBang.getNgayKetThuc()));

            return ps.executeUpdate() > 0;
        }
    }


    public boolean deleteMatBang(int id) {
        String sql = "DELETE FROM mat_bang WHERE id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            return ps.executeUpdate() > 0;
        } catch (SQLException e) {
            e.printStackTrace();
            return false;
        }
    }


    public MatBang getMatBangById(int id) {
        String sql = "SELECT * FROM mat_bang WHERE id = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setInt(1, id);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return mapResultSetToMatBang(rs);
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return null;
    }


    public boolean existsByMaMatBang(String maMatBang) {
        String sql = "SELECT COUNT(*) FROM mat_bang WHERE ma_mat_bang = ?";

        try (Connection conn = DBContext.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {

            ps.setString(1, maMatBang);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) {
                    return rs.getInt(1) > 0;
                }
            }
        } catch (SQLException e) {
            e.printStackTrace();
        }

        return false;
    }


    private boolean validateDateRange(MatBang matBang) {
        LocalDate ngayBatDau = matBang.getNgayBatDau();
        LocalDate ngayKetThuc = matBang.getNgayKetThuc();

        if (ngayBatDau == null || ngayKetThuc == null) {
            return false;
        }

        long daysBetween = ChronoUnit.DAYS.between(ngayBatDau, ngayKetThuc);
        return daysBetween >= 180;
    }


    private MatBang mapResultSetToMatBang(ResultSet rs) throws SQLException {
        MatBang mb = new MatBang();
        mb.setId(rs.getInt("id"));
        mb.setMaMatBang(rs.getString("ma_mat_bang"));
        mb.setTrangThai(rs.getString("trang_thai"));
        mb.setDienTich(rs.getDouble("dien_tich"));
        mb.setTang(rs.getInt("tang"));
        mb.setLoaiMatBang(rs.getString("loai_mat_bang"));
        mb.setGiaTien(rs.getDouble("gia_tien"));
        mb.setNgayBatDau(rs.getDate("ngay_bat_dau").toLocalDate());
        mb.setNgayKetThuc(rs.getDate("ngay_ket_thuc").toLocalDate());
        return mb;
    }
}
