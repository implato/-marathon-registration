package com.marathon.dao;

import com.marathon.model.MarathonRunner;
import com.marathon.util.DBUtil;
import java.sql.*;
import java.util.ArrayList;
import java.util.List;

public class MarathonRunnerDAOImpl implements MarathonRunnerDAO {

    @Override
    public void insert(MarathonRunner runner) {
        String sql = "INSERT INTO marathon_runner (name, student_id, phone, event_category, status) VALUES (?, ?, ?, ?, ?)";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, runner.getName());
            ps.setString(2, runner.getStudentId());
            ps.setString(3, runner.getPhone());
            ps.setString(4, runner.getEventCategory());
            ps.setString(5, runner.getStatus());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Insert failed", e);
        }
    }

    @Override
    public MarathonRunner findById(int id) {
        String sql = "SELECT * FROM marathon_runner WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ResultSet rs = ps.executeQuery();
            if (rs.next()) {
                return mapRow(rs);
            }
        } catch (SQLException e) {
            throw new RuntimeException("Find by id failed", e);
        }
        return null;
    }

    @Override
    public List<MarathonRunner> findAll() {
        List<MarathonRunner> list = new ArrayList<>();
        String sql = "SELECT * FROM marathon_runner ORDER BY id DESC";
        try (Connection conn = DBUtil.getConnection();
             Statement st = conn.createStatement();
             ResultSet rs = st.executeQuery(sql)) {
            while (rs.next()) {
                list.add(mapRow(rs));
            }
        } catch (SQLException e) {
            throw new RuntimeException("Find all failed", e);
        }
        return list;
    }

    @Override
    public void update(MarathonRunner runner) {
        String sql = "UPDATE marathon_runner SET name=?, student_id=?, phone=?, event_category=?, status=? WHERE id=?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, runner.getName());
            ps.setString(2, runner.getStudentId());
            ps.setString(3, runner.getPhone());
            ps.setString(4, runner.getEventCategory());
            ps.setString(5, runner.getStatus());
            ps.setInt(6, runner.getId());
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Update failed", e);
        }
    }

    @Override
    public void delete(int id) {
        String sql = "DELETE FROM marathon_runner WHERE id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, id);
            ps.executeUpdate();
        } catch (SQLException e) {
            throw new RuntimeException("Delete failed", e);
        }
    }

    private MarathonRunner mapRow(ResultSet rs) throws SQLException {
        MarathonRunner r = new MarathonRunner();
        r.setId(rs.getInt("id"));
        r.setName(rs.getString("name"));
        r.setStudentId(rs.getString("student_id"));
        r.setPhone(rs.getString("phone"));
        r.setEventCategory(rs.getString("event_category"));
        r.setStatus(rs.getString("status"));
        return r;
    }
}
