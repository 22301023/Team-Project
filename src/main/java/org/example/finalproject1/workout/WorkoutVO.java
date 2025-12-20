package org.example.finalproject1.workout;

import java.sql.Date;

public class WorkoutVO {
    private int workout_Id;
    private int user_id; // 외래키 추가
    private String description;
    private String activity_Name;
    private int duration_Min;
    private int burned_Calories;
    private Date workout_Date;

    public int getWorkout_Id() {
        return workout_Id;
    }

    public void setWorkout_Id(int workout_Id) {
        this.workout_Id = workout_Id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getActivity_Name() {
        return activity_Name;
    }

    public void setActivity_Name(String activity_Name) {
        this.activity_Name = activity_Name;
    }

    public int getDuration_Min() {
        return duration_Min;
    }

    public void setDuration_Min(int duration_Min) {
        this.duration_Min = duration_Min;
    }

    public int getBurned_Calories() {
        return burned_Calories;
    }

    public void setBurned_Calories(int burned_Calories) {
        this.burned_Calories = burned_Calories;
    }

    public Date getWorkout_Date() {
        return workout_Date;
    }

    public void setWorkout_Date(Date workout_Date) {
        this.workout_Date = workout_Date;
    }



}