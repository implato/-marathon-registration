package com.marathon.model;

public class MarathonRunner {
    private int id;
    private String name;
    private String studentId;
    private String phone;
    private String eventCategory;  // 5km, 10km, half, full
    private String status;         // PENDING, APPROVED, REJECTED

    public MarathonRunner() {}

    public MarathonRunner(String name, String studentId, String phone, String eventCategory) {
        this.name = name;
        this.studentId = studentId;
        this.phone = phone;
        this.eventCategory = eventCategory;
        this.status = "PENDING";
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getName() { return name; }
    public void setName(String name) { this.name = name; }

    public String getStudentId() { return studentId; }
    public void setStudentId(String studentId) { this.studentId = studentId; }

    public String getPhone() { return phone; }
    public void setPhone(String phone) { this.phone = phone; }

    public String getEventCategory() { return eventCategory; }
    public void setEventCategory(String eventCategory) { this.eventCategory = eventCategory; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }
}
