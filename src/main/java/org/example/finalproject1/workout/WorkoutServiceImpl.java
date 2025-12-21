package org.example.finalproject1.workout;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class WorkoutServiceImpl implements WorkoutService {

    @Autowired
    private WorkoutDAO workoutDAO;

    @Override
    public List<WorkoutVO> getWorkoutList(int userId) {
        // DAO에게 userId를 전달
        return workoutDAO.getWorkoutList(userId);
    }

    @Override
    public int saveWorkout(WorkoutVO workoutVO) {
        return workoutDAO.insertWorkout(workoutVO);
    }

    @Override
    public int getTodayWorkoutCalories(int userId) {
        return workoutDAO.getTodayWorkoutCalories(userId);
    }

    @Override
    public WorkoutVO getWorkout(int id) {
        return workoutDAO.getWorkout(id);
    }

    // [추가]
    @Override
    public int updateWorkout(WorkoutVO workoutVO) {
        return workoutDAO.updateWorkout(workoutVO);
    }

    // [추가]
    @Override
    public int deleteWorkout(int id) {
        return workoutDAO.deleteWorkout(id);
    }
}