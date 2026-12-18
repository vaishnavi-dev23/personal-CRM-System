package com.codtech.model;

import java.sql.Timestamp;

public class Interaction {

    private int interactionId;
    private int contactId;
    private String interactionType;
    private Timestamp interactionDate;
    private String description;

    public Interaction() {
    }

    public int getInteractionId() {
        return interactionId;
    }

    public void setInteractionId(int interactionId) {
        this.interactionId = interactionId;
    }

    public int getContactId() {
        return contactId;
    }

    public void setContactId(int contactId) {
        this.contactId = contactId;
    }

    public String getInteractionType() {
        return interactionType;
    }

    public void setInteractionType(String interactionType) {
        this.interactionType = interactionType;
    }

    public Timestamp getInteractionDate() {
        return interactionDate;
    }

    public void setInteractionDate(Timestamp interactionDate) {
        this.interactionDate = interactionDate;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }
}