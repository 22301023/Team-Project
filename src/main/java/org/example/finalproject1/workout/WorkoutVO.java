package org.example.finalproject1.workout;

import java.sql.Date;

public class WorkoutVO {
    private int workoutId;
    private String description;
    private String activityName;
    private int durationMin;
    private int burnedCalories;
    private Date workoutDate;

    public int getWorkoutId() { return workoutId; }
    public void setWorkoutId(int workoutId) { this.workoutId = workoutId; }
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