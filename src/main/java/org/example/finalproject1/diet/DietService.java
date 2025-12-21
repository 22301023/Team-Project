package org.example.finalproject1.diet;

import java.util.List;

public interface DietService {

    public int saveDiet(DietVO dietVO);
    public List<DietVO> getDietList(int userId);
    public int getTodayDietCalories(int userId);
    public DietVO getDiet(int id);
    public int updateDiet(DietVO dietVO);
    public int deleteDiet(int id);

}