package com.codtech.dao;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.List;

import com.codtech.model.Interaction;
import com.codtech.util.DBConnection;

public class InteractionDAO {

    // Add Interaction
    public boolean addInteraction(Interaction interaction) {

        String sql = "INSERT INTO interactions "
                + "(contact_id, interaction_type, description) "
                + "VALUES (?, ?, ?)";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, interaction.getContactId());
            ps.setString(2, interaction.getInteractionType());
            ps.setString(3, interaction.getDescription());

            return ps.executeUpdate() > 0;

        } catch (Exception e) {
            e.printStackTrace();
        }

        return false;
    }

    // View Interactions
    public List<Interaction> getInteractionsByContactId(
            int contactId, int userId) {

        List<Interaction> interactions = new ArrayList<>();

        String sql = "SELECT i.* FROM interactions i "
                + "JOIN contacts c ON i.contact_id = c.contact_id "
                + "WHERE i.contact_id = ? AND c.user_id = ? "
                + "ORDER BY i.interaction_date DESC";

        try (Connection con = DBConnection.getConnection();
             PreparedStatement ps = con.prepareStatement(sql)) {

            ps.setInt(1, contactId);
            ps.setInt(2, userId);

            ResultSet rs = ps.executeQuery();

            while (rs.next()) {

                Interaction interaction = new Interaction();

                interaction.setInteractionId(
                        rs.getInt("interaction_id"));

                interaction.setContactId(
                        rs.getInt("contact_id"));

                interaction.setInteractionType(
                        rs.getString("interaction_type"));

                interaction.setInteractionDate(
                        rs.getTimestamp("interaction_date"));

                interaction.setDescription(
                        rs.getString("description"));

                interactions.add(interaction);
            }

        } catch (Exception e) {
            e.printStackTrace();
        }

        return interactions;
    }
}