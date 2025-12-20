package org.example.finalproject1;

import org.example.finalproject1.diet.DietService;
import org.example.finalproject1.workout.WorkoutService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestMethod;

@Controller
public class HomeController {

    @Autowired
    private DietService dietService;

    @Autowired
    private WorkoutService workoutService;

    /*
    "/" 는 접속 시 최초 접속되는 값을 말한다
    이후 return을 "home" 으로 변경해주면 자동으로 접속 시
    context에서 지정한 폴더에서 home을 찾는다.
     */
    @GetMapping(value = "/")
    public String home(Model model) {
        return "home";
    }

    /*
    public String home() {

        int todayIntake = dietService.getTodayDietCalories();
        int todayBurned = workoutService.getTodayWorkoutCalories();

        int goalCalories = 2400;

        int netCalories = todayIntake - todayBurned;

        int remainingCalories = goalCalories - netCalories;

        int progressPercent = 0;
        if (goalCalories > 0) {
            progressPercent = (int) ((double) netCalories / goalCalories * 100);
        }

        String statusMessage;
        String statusColor;

        if (remainingCalories < 0) {
            statusMessage = "앗! 목표 칼로리를 초과했어요 😅";
            statusColor = "danger";
        } else if (remainingCalories < 300) {
            statusMessage = "목표 달성까지 얼마 안 남았어요! 👌";
            statusColor = "warning";
        } else {
            statusMessage = "아직 더 드셔도 괜찮아요 🍖";
            statusColor = "success";
        }

        model.addAttribute("todayIntake", todayIntake);
        model.addAttribute("todayBurned", todayBurned);
        model.addAttribute("netCalories", netCalories);
        model.addAttribute("remainingCalories", remainingCalories);
        model.addAttribute("progressPercent", progressPercent);
        model.addAttribute("goalCalories", goalCalories);
        model.addAttribute("statusMessage", statusMessage);
        model.addAttribute("statusColor", statusColor);


        return "home";
    }
     */


    @RequestMapping(value = "/homepage", method = RequestMethod.GET)
    String homepage() {
        return "homepage";
    }
}