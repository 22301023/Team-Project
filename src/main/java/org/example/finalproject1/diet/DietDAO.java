package org.example.finalproject1.diet;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class DietDAO {

    @Autowired
    private SqlSession sqlSession;

    public int insertDiet(DietVO dietVO) {
        System.out.println("DietDAO 실행: insertDiet 쿼리 호출");
        int result = sqlSession.insert( "diet.insertDiet", dietVO);
        return result;
    }

    public List<DietVO> getDietList() {
        return sqlSession.selectList("diet.getDietList");
    }

    public int getTodayDietCalories() {
        return sqlSession.selectOne("diet.getTodayDietCalories");
    }

    public DietVO getDiet(int id) {
        return sqlSession.selectOne("diet.getDiet", id);
    }

    public int updateDiet(DietVO dietVO) {
        return sqlSession.update("diet.updateDiet", dietVO);
    }

    public int deleteDiet(int id) {
        return sqlSession.delete("diet.deleteDiet", id);
    }

}