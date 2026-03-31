package model;

public class RideBooking {
    private int id;
    private int bikeId;
    private String bikeName;
    private String username;
    private int durationHours;
    private String pickupPoint;
    private String dropPoint;
    private String status;

    public RideBooking() {}

    public RideBooking(int id, int bikeId, String bikeName, String username, int durationHours, String pickupPoint, String dropPoint, String status) {
        this.id = id;
        this.bikeId = bikeId;
        this.bikeName = bikeName;
        this.username = username;
        this.durationHours = durationHours;
        this.pickupPoint = pickupPoint;
        this.dropPoint = dropPoint;
        this.status = status;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getBikeId() { return bikeId; }
    public void setBikeId(int bikeId) { this.bikeId = bikeId; }

    public String getBikeName() { return bikeName; }
    public void setBikeName(String bikeName) { this.bikeName = bikeName; }

    public String getUsername() { return username; }
    public void setUsername(String username) { this.username = username; }

    public int getDurationHours() { return durationHours; }
    public void setDurationHours(int durationHours) { this.durationHours = durationHours; }

    public String getPickupPoint() { return pickupPoint; }
    public void setPickupPoint(String pickupPoint) { this.pickupPoint = pickupPoint; }

    public String getDropPoint() { return dropPoint; }
    public void setDropPoint(String dropPoint) { this.dropPoint = dropPoint; }

    public String getStatus() { return status; }
    public void setStatus(String status) { this.status = status; }

    @Override
    public String toString() {
        return id + ":" + bikeId + ":" + bikeName + ":" + username + ":" + durationHours + ":" + pickupPoint + ":" + dropPoint + ":" + status;
    }
}
