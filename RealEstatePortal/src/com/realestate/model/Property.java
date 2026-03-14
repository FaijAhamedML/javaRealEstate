package com.realestate.model;

public class Property {
    private int id;
    private String title;
    private String description;
    private String type;        // Sale / Rent
    private String category;   // House, Apartment, Villa, etc.
    private double price;
    private String location;
    private String city;
    private int bedrooms;
    private int bathrooms;
    private double areaSqft;
    private String imageUrl;
    private String status;     // Available, Sold, Rented
    private int agentId;
    private String createdAt;

    public Property() {}

    public Property(int id, String title, String description, String type,
                    String category, double price, String location, String city,
                    int bedrooms, int bathrooms, double areaSqft,
                    String imageUrl, String status, int agentId, String createdAt) {
        this.id = id;
        this.title = title;
        this.description = description;
        this.type = type;
        this.category = category;
        this.price = price;
        this.location = location;
        this.city = city;
        this.bedrooms = bedrooms;
        this.bathrooms = bathrooms;
        this.areaSqft = areaSqft;
        this.imageUrl = imageUrl;
        this.status = status;
        this.agentId = agentId;
        this.createdAt = createdAt;
    }

    // Getters & Setters
    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public String getTitle() { return title; }
    public void setTitle(String title) { this.title = title; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getType() { return type; }
    public void setType(String type) { this.type = type; }

    public String getCategory() { return category; }
    public void setCategory(String category) { this.category = category; }

    public double getPrice() { return price; }
    public void setPrice(double price) { this.price = price; }

    public String getLocation() { return location; }
    public void setLocation(String location) { this.location = location; }

    public String getCity() { return city; }
    public void setCity(String city) { this.city = city; }

    public int getBedrooms() { return bedrooms; }
    public void setBedrooms(int bedrooms) { this.bedrooms = bedrooms; }

    public int getBathrooms() { return bathrooms; }
    public void setBathrooms(int bathrooms) { this.bathrooms = bathrooms; }

    public double getAreaSqft() { return areaSqft; }
    public void setAreaSqft(double areaSqft) { this.areaSqft = areaSqft; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    public int getAgentId() { return agentId; }
    public void setAgentId(int agentId) { this.agentId = agentId; }

    public String getCreatedAt() { return createdAt; }
    public void setCreatedAt(String createdAt) { this.createdAt = createdAt; }

    @Override
    public String toString() {
        return "Property{id=" + id + ", title='" + title + "', type='" + type +
               "', price=" + price + ", city='" + city + "', status='" + status + "'}";
    }
}
