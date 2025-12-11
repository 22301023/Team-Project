package org.example.finalproject1.workout;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class WorkoutServiceImpl implements WorkoutService {

    @Autowired
    private WorkoutDAO workoutDAO;

    @Override
    public int saveWorkout(WorkoutVO workoutVO) {
        return workoutDAO.insertWorkout(workoutVO);
    }

    @Override
    public List<WorkoutVO> getWorkoutList() {
        return workoutDAO.getWorkoutList();
    }

    @Override
    public int getTodayWorkoutCalories() {
        return workoutDAO.getTodayWorkoutCalories();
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