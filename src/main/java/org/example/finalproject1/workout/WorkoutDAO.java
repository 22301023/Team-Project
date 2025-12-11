package org.example.finalproject1.workout;

import org.apache.ibatis.session.SqlSession;
import org.example.finalproject1.diet.DietVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;
import java.util.List;

@Repository
public class WorkoutDAO {

    @Autowired
    private SqlSession sqlSession;

    public int insertWorkout(WorkoutVO workoutVO) {
        return sqlSession.insert("workout.insertWorkout", workoutVO);
    }

    public List<WorkoutVO> getWorkoutList() {
        return sqlSession.selectList("workout.getWorkoutList");
    }

    public int getTodayWorkoutCalories() {
        return sqlSession.selectOne("workout.getTodayWorkoutCalories");
    }

    public WorkoutVO getWorkout(int id) {
        return sqlSession.selectOne("workout.getWorkout", id);
    }

    public int updateWorkout(WorkoutVO workoutVO) {
        return sqlSession.update("workout.updateWorkout", workoutVO);
    }

    public int deleteWorkout(int id) {
        return sqlSession.delete("workout.deleteWorkout", id);
    }
}