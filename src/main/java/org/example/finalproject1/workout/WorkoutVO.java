package org.example.finalproject1.workout;

import java.util.Date; // java.sql.Date 대신 util.Date 사용 권장

public class WorkoutVO {
    private int workoutId;      // workout_Id -> workoutId
    private int userId;         // user_id -> userId
    private String description;
    private String activityName; // activity_Name -> activityName
    private int durationMin;    // duration_Min -> durationMin
    private int burnedCalories; // burned_Calories -> burnedCalories
    private Date workoutDate;   // workout_Date -> workoutDate

    // Getter & Setter
    public int getWorkoutId() { return workoutId; }
    public void setWorkoutId(int workoutId) { this.workoutId = workoutId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getDescription() { return description; }
    public void setDescription(String description) { this.description = description; }

    public String getActivityName() { return activityName; }
    public void setActivityName(String activityName) { this.activityName = activityName; }

    public int getDurationMin() { return durationMin; }
    public void setDurationMin(int durationMin) { this.durationMin = durationMin; }

    public int getBurnedCalories() { return burnedCalories; }
    public void setBurnedCalories(int burnedCalories) { this.burnedCalories = burnedCalories; }

    public Date getWorkoutDate() { return workoutDate; }
    public void setWorkoutDate(Date workoutDate) { this.workoutDate = workoutDate; }
}