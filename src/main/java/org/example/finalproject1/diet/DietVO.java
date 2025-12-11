package org.example.finalproject1.diet;

import java.sql.Date;

// 식단 정보를 담는 Value Object
public class DietVO {
    private int dietId;
    private int userId;
    private String mealType; // BREAKFAST, LUNCH, DINNER, SNACK
    private String imageUrl; // S3 또는 로컬 저장 경로
    private String foodName; // AI가 분석한 음식 이름
    private int calories;    // 총 칼로리
    private double carbs;    // 탄수화물 (g)
    private double protein;  // 단백질 (g)
    private double fat;      // 지방 (g)
    private Date dietDate;

    // 기본 생성자
    public DietVO() {}



    public int getDietId() {
        return dietId;
    }

    public void setDietId(int dietId) {
        this.dietId = dietId;
    }

    public int getUserId() {
        return userId;
    }

    public void setUserId(int userId) {
        this.userId = userId;
    }

    public String getMealType() {
        return mealType;
    }

    public void setMealType(String mealType) {
        this.mealType = mealType;
    }

    public String getImageUrl() {
        return imageUrl;
    }

    public void setImageUrl(String imageUrl) {
        this.imageUrl = imageUrl;
    }

    public String getFoodName() {
        return foodName;
    }

    public void setFoodName(String foodName) {
        this.foodName = foodName;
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

    public Date getDietDate() {
        return dietDate;
    }

    public void setDietDate(Date dietDate) {
        this.dietDate = dietDate;
    }

    @Override
    public String toString() {
        return "DietVO [foodName=" + foodName + ", calories=" + calories +
                ", carbs=" + carbs + ", protein=" + protein + ", fat=" + fat + "]";
    }
}