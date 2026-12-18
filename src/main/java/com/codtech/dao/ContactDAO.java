package com.codtech.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.codtech.model.Contact;
import com.codtech.util.DBConnection;

public class ContactDAO {

    // Add New Contact
    public boolean addContact(Contact contact) {

        String sql = "INSERT INTO contacts "
                + "(user_id, full_name, email, phone, company, category, address, notes) "
                + "VALUES (?, ?, ?, ?, ?, ?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, contact.getUserId());
            ps.setString(2, contact.getFullName());
            ps.setString(3, contact.getEmail());
            ps.setString(4, contact.getPhone());
            ps.setString(5, contact.getCompany());
            ps.setString(6, contact.getCategory());
            ps.setString(7, contact.getAddress());
            ps.setString(8, contact.getNotes());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // View All Contacts of Logged-in User
    public List<Contact> getContactsByUserId(int userId) {

        List<Contact> contacts = new ArrayList<>();

        String sql = "SELECT * FROM contacts WHERE user_id = ? ORDER BY contact_id DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Contact contact = new Contact();

                    contact.setContactId(rs.getInt("contact_id"));
                    contact.setUserId(rs.getInt("user_id"));
                    contact.setFullName(rs.getString("full_name"));
                    contact.setEmail(rs.getString("email"));
                    contact.setPhone(rs.getString("phone"));
                    contact.setCompany(rs.getString("company"));
                    contact.setCategory(rs.getString("category"));
                    contact.setAddress(rs.getString("address"));
                    contact.setNotes(rs.getString("notes"));

                    contacts.add(contact);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return contacts;
    }

    // Update Contact
    public boolean updateContact(Contact contact) {

        String sql = "UPDATE contacts SET full_name=?, email=?, phone=?, "
                + "company=?, category=?, address=?, notes=? "
                + "WHERE contact_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setString(1, contact.getFullName());
            ps.setString(2, contact.getEmail());
            ps.setString(3, contact.getPhone());
            ps.setString(4, contact.getCompany());
            ps.setString(5, contact.getCategory());
            ps.setString(6, contact.getAddress());
            ps.setString(7, contact.getNotes());
            ps.setInt(8, contact.getContactId());
            ps.setInt(9, contact.getUserId());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Delete Contact
    public boolean deleteContact(int contactId, int userId) {

        String sql = "DELETE FROM contacts WHERE contact_id=? AND user_id=?";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, contactId);
            ps.setInt(2, userId);

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // Search Contacts
    public List<Contact> searchContacts(int userId, String keyword) {

        List<Contact> contacts = new ArrayList<>();

        String sql = "SELECT * FROM contacts WHERE user_id=? "
                + "AND (full_name LIKE ? OR email LIKE ? OR company LIKE ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            String search = "%" + keyword + "%";

            ps.setInt(1, userId);
            ps.setString(2, search);
            ps.setString(3, search);
            ps.setString(4, search);

            try (ResultSet rs = ps.executeQuery()) {

                while (rs.next()) {

                    Contact contact = new Contact();

                    contact.setContactId(rs.getInt("contact_id"));
                    contact.setUserId(rs.getInt("user_id"));
                    contact.setFullName(rs.getString("full_name"));
                    contact.setEmail(rs.getString("email"));
                    contact.setPhone(rs.getString("phone"));
                    contact.setCompany(rs.getString("company"));
                    contact.setCategory(rs.getString("category"));
                    contact.setAddress(rs.getString("address"));
                    contact.setNotes(rs.getString("notes"));

                    contacts.add(contact);
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return contacts;
    }
    
    public Contact getContactById(int contactId, int userId) {

        Contact contact = null;

        String sql = "SELECT * FROM contacts WHERE contact_id=? AND user_id=?";

        try (java.sql.Connection con = com.codtech.util.DBConnection.getConnection();
             java.sql.PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, contactId);
            ps.setInt(2, userId);

            java.sql.ResultSet rs = ps.executeQuery();

            if (rs.next()) {
                contact = new Contact();

                contact.setContactId(rs.getInt("contact_id"));
                contact.setUserId(rs.getInt("user_id"));
                contact.setFullName(rs.getString("full_name"));
                contact.setEmail(rs.getString("email"));
                contact.setPhone(rs.getString("phone"));
                contact.setCompany(rs.getString("company"));
                contact.setCategory(rs.getString("category"));
                contact.setAddress(rs.getString("address"));
                contact.setNotes(rs.getString("notes"));
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return contact;
    } 
    
    public List<Contact> getContactsByCategory(int userId, String category) {

        List<Contact> contacts = new java.util.ArrayList<>();

        String sql = "SELECT * FROM contacts WHERE user_id=? AND category=? ORDER BY contact_id DESC";

        try (java.sql.Connection con = com.codtech.util.DBConnection.getConnection();
             java.sql.PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, userId);
            ps.setString(2, category);

            java.sql.ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Contact contact = new Contact();

                contact.setContactId(rs.getInt("contact_id"));
                contact.setUserId(rs.getInt("user_id"));
                contact.setFullName(rs.getString("full_name"));
                contact.setEmail(rs.getString("email"));
                contact.setPhone(rs.getString("phone"));
                contact.setCompany(rs.getString("company"));
                contact.setCategory(rs.getString("category"));
                contact.setAddress(rs.getString("address"));
                contact.setNotes(rs.getString("notes"));

                contacts.add(contact);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return contacts;
    }
}