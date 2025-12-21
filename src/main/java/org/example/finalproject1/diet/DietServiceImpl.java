package org.example.finalproject1.diet;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class DietServiceImpl implements DietService {

    @Autowired
    private DietDAO dietDAO;

    @Override
    public int saveDiet(DietVO dietVO) {
        System.out.println("DietServiceImpl 실행: DB 저장 로직 수행");
        return dietDAO.insertDiet(dietVO);
    }

    @Override
    public List<DietVO> getDietList(int userId) {
        return dietDAO.getDietList(userId);
    }

    @Override
    public int getTodayDietCalories(int userId) {
        return dietDAO.getTodayDietCalories(userId);
    }

    @Override
    public DietVO getDiet(int id) {
        return dietDAO.getDiet(id);
    }

    @Override
    public int updateDiet(DietVO dietVO) {
        return dietDAO.updateDiet(dietVO);
    }

    @Override
    public int deleteDiet(int id) {
        return dietDAO.deleteDiet(id);
    }

}