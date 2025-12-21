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
        int result;
        result = sqlSession.insert( "DietDAO.insertDiet", dietVO);
        return result;
    }

    public List<DietVO> getDietList(int userId) {
        return sqlSession.selectList("DietDAO.getDietList", userId);
    }

    public int getTodayDietCalories(int userId) {
        Integer result = sqlSession.selectOne("DietDAO.getTodayDietCalories", userId);
        return (result == null) ? 0 : result; // null이면 0을 반환
    }

    public DietVO getDiet(int id) {
        return sqlSession.selectOne("DietDAO.getDiet", id);
    }

    public int updateDiet(DietVO dietVO) {
        return sqlSession.update("DietDAO.updateDiet", dietVO);
    }

    public int deleteDiet(int id) {
        return sqlSession.delete("DietDAO.deleteDiet", id);
    }

}