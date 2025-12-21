package org.example.finalproject1.diet;

import java.sql.Date;

public class DietVO {
    // 변수명 표준화 (낙타 표기법)
    private int dietId;       // diet_id -> dietId
    private int userId;       // user_id -> userId
    private String mealType;  // meal_type -> mealType
    private String imageUrl;  // image_Url -> imageUrl
    private String foodName;  // food_Name -> foodName
    private int calories;
    private double carbs;
    private double protein;
    private double fat;
    private Date dietDate;    // diet_date -> dietDate

    // Getter & Setter
    public int getDietId() { return dietId; }
    public void setDietId(int dietId) { this.dietId = dietId; }

    public int getUserId() { return userId; }
    public void setUserId(int userId) { this.userId = userId; }

    public String getMealType() { return mealType; }
    public void setMealType(String mealType) { this.mealType = mealType; }

    public String getImageUrl() { return imageUrl; }
    public void setImageUrl(String imageUrl) { this.imageUrl = imageUrl; }

    public String getFoodName() { return foodName; }
    public void setFoodName(String foodName) { this.foodName = foodName; }

    public int getCalories() { return calories; }
    public void setCalories(int calories) { this.calories = calories; }

    public double getCarbs() { return carbs; }
    public void setCarbs(double carbs) { this.carbs = carbs; }

    public double getProtein() { return protein; }
    public void setProtein(double protein) { this.protein = protein; }

    public double getFat() { return fat; }
    public void setFat(double fat) { this.fat = fat; }

    public Date getDietDate() { return dietDate; }
    public void setDietDate(Date dietDate) { this.dietDate = dietDate; }

    @Override
    public String toString() {
        return "DietVO [dietId=" + dietId + ", foodName=" + foodName + ", calories=" + calories + "]";
    }
}