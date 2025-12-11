package org.example.finalproject1.workout;

import org.example.finalproject1.AiService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Controller
@RequestMapping("/workout")
public class WorkoutController {

    @Autowired
    private AiService aiService;

    @Autowired
    private WorkoutService workoutService;

    // 1. 입력 폼 이동
    @RequestMapping(value = "/write", method = RequestMethod.GET)
    public String writePage() {
        return "workout/workout_form";
    }

    // 2. 텍스트 분석 (AJAX)
    @RequestMapping(value = "/analyze", method = RequestMethod.POST)
    @ResponseBody
    public WorkoutVO analyzeWorkout(@RequestParam("text") String text) {
        try {
            System.out.println("운동 분석 요청: " + text);
            WorkoutVO result = aiService.analyzeWorkoutText(text);
            result.setDescription(text); // 원본 텍스트도 VO에 담아서 반환
            return result;
        } catch (Exception e) {
            e.printStackTrace();
            return new WorkoutVO();
        }
    }

    // 3. 저장
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    public String saveWorkout(WorkoutVO workoutVO) {
        workoutService.saveWorkout(workoutVO);
        return "redirect:/workout/list";
    }

    // 4. 목록 조회
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String workoutList(Model model) {
        List<WorkoutVO> list = workoutService.getWorkoutList();
        model.addAttribute("workoutList", list);
        return "workout/list";
    }

    @RequestMapping(value = "/delete/{id}", method = RequestMethod.GET)
    public String deleteWorkout(@PathVariable("id") int id) {
        workoutService.deleteWorkout(id);
        return "redirect:/workout/list";
    }

    // [추가] 수정 페이지 이동
    @RequestMapping(value = "/edit/{id}", method = RequestMethod.GET)
    public String editPage(@PathVariable("id") int id, Model model) {
        WorkoutVO vo = workoutService.getWorkout(id);
        model.addAttribute("workout", vo);
        return "workout/edit_form";
    }

    // [추가] 수정 처리
    @RequestMapping(value = "/edit/save", method = RequestMethod.POST)
    public String editWorkout(WorkoutVO workoutVO) {
        workoutService.updateWorkout(workoutVO);
        return "redirect:/workout/list";
    }
}