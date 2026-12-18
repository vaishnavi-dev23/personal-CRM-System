package com.codtech.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.codtech.model.Reminder;
import com.codtech.util.DBConnection;

public class ReminderDAO {

    public boolean addReminder(Reminder reminder) {

        String sql = "INSERT INTO reminders "
                + "(contact_id, reminder_title, reminder_date, description) "
                + "VALUES (?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reminder.getContactId());
            ps.setString(2, reminder.getReminderTitle());
            ps.setTimestamp(3, reminder.getReminderDate());
            ps.setString(4, reminder.getDescription());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    public List<Reminder> getRemindersByUserId(int userId) {

        List<Reminder> reminders = new ArrayList<>();

        String sql = "SELECT r.* FROM reminders r "
                + "JOIN contacts c ON r.contact_id = c.contact_id "
                + "WHERE c.user_id = ? "
                + "ORDER BY r.reminder_date ASC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Reminder reminder = new Reminder();

                reminder.setReminderId(rs.getInt("reminder_id"));
                reminder.setContactId(rs.getInt("contact_id"));
                reminder.setReminderTitle(rs.getString("reminder_title"));
                reminder.setReminderDate(rs.getTimestamp("reminder_date"));
                reminder.setDescription(rs.getString("description"));
                reminder.setStatus(rs.getString("status"));

                reminders.add(reminder);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return reminders;
    }
    
    public boolean updateReminderStatus(int reminderId, int userId) {

        String sql = "UPDATE reminders r "
                + "JOIN contacts c ON r.contact_id = c.contact_id "
                + "SET r.status = 'Completed' "
                + "WHERE r.reminder_id = ? AND c.user_id = ?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, reminderId);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }
}