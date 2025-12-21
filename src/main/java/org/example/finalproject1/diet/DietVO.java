package org.example.finalproject1.diet;

import java.sql.Date;
import java.sql.Timestamp;

public class DietVO {
    private int diet_id;
    private int user_id;       // 외래키
    private String meal_type; // BREAKFAST, LUNCH, DINNER, SNACK
    private String image_Url; // S3 또는 로컬 저장 경로
    private String food_Name; // AI가 분석한 음식 이름
    private int calories;    // 총 칼로리
    private double carbs;    // 탄수화물 (g)
    private double protein;  // 단백질 (g)
    private double fat;      // 지방 (g)
    private Date diet_date;

    public DietVO(){};




    public int getDiet_id() {
        return diet_id;
    }

    public void setDiet_id(int diet_id) {
        this.diet_id = diet_id;
    }

    public int getUser_id() {
        return user_id;
    }

    public void setUser_id(int user_id) {
        this.user_id = user_id;
    }

    public String getMeal_type() {
        return meal_type;
    }

    public void setMeal_type(String meal_type) {
        this.meal_type = meal_type;
    }

    public String getImage_Url() {
        return image_Url;
    }

    public void setImage_Url(String image_Url) {
        this.image_Url = image_Url;
    }

    public String getFood_Name() {
        return food_Name;
    }

    public void setFood_Name(String food_Name) {
        this.food_Name = food_Name;
    }

    public int getCalories() {
        return calories;
    }

    public void setCalories(int calories) {
        this.calories = calories;
    }

    public double getCarbs() {
        return carbs;
    }

    public void setCarbs(double carbs) {
        this.carbs = carbs;
    }

    public double getProtein() {
        return protein;
    }

    public void setProtein(double protein) {
        this.protein = protein;
    }

    public double getFat() {
        return fat;
    }

    public void setFat(double fat) {
        this.fat = fat;
    }

    public Date getDiet_Date() {
        return diet_date;
    }

    public void setDiet_Date(Date diet_Date) {
        this.diet_date = diet_Date;
    }




    @Override
    public String toString() {
        return "DietVO [foodName=" + food_Name + ", calories=" + calories +
                ", carbs=" + carbs + ", protein=" + protein + ", fat=" + fat + "]";
    }
}