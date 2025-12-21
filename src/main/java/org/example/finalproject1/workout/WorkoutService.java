package org.example.finalproject1.workout;
import java.util.List;

public interface WorkoutService {
    public int saveWorkout(WorkoutVO workoutVO);

    public List<WorkoutVO> getWorkoutList(int userId);
    public int getTodayWorkoutCalories();
    public WorkoutVO getWorkout(int id);
    public int updateWorkout(WorkoutVO workoutVO);
    public int deleteWorkout(int id);
}