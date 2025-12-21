package org.example.finalproject1.workout;

import org.example.finalproject1.AiService;
import org.example.finalproject1.user.UserVO; // UserVO 위치 확인 후 import 필요
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession; // 세션 사용을 위한 import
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
    public String writePage(HttpSession session) {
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

    // 3. 저장 (여기가 핵심 수정 부분입니다!)
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    public String saveWorkout(WorkoutVO workoutVO, HttpSession session) {
        // 세션에서 로그인한 사용자 정보 가져오기
        // (LoginController에서 session.setAttribute("login", userVO) 했다고 가정)
        Object loginUser = session.getAttribute("user");

        UserVO user = (UserVO) loginUser;

        System.out.println("=====================================");
        System.out.println("현재 로그인된 사용자: " + user);
        System.out.println("User ID 값: " + user.getUser_id());
        System.out.println("=====================================");

        if (user.getUser_id() == 0) {
            System.out.println("❌ 오류: 사용자 ID가 0입니다. UserVO 매핑을 확인하세요.");
            return "redirect:/login/login"; // 다시 로그인 유도
        }


        workoutVO.setUserId(user.getUser_id()); // 로그인한 사용자의 ID를 VO에 심어줌
        workoutService.saveWorkout(workoutVO);



        return "redirect:/workout/list";

    }

    // 4. 목록 조회
    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String workoutList(Model model, HttpSession session) {
        // 1. 세션에서 로그인 정보 가져오기
        UserVO user = (UserVO) session.getAttribute("user");


        // 3. 사용자 ID(user.getUserId())를 넘겨서 해당 유저의 리스트만 가져오기
        List<WorkoutVO> list = workoutService.getWorkoutList(user.getUser_id());

        model.addAttribute("workoutList", list);
        return "workout/list";
    }

    // 삭제
    @RequestMapping(value = "/delete/{id}", method = RequestMethod.GET)
    public String deleteWorkout(@PathVariable("id") int id) {
        workoutService.deleteWorkout(id);
        return "redirect:/workout/list";
    }

    // 수정 페이지 이동
    @RequestMapping(value = "/edit/{id}", method = RequestMethod.GET)
    public String editPage(@PathVariable("id") int id, Model model) {
        WorkoutVO vo = workoutService.getWorkout(id);
        model.addAttribute("workout", vo);
        return "workout/edit_form";
    }

    // 수정 처리
    @RequestMapping(value = "/edit/save", method = RequestMethod.POST)
    public String editWorkout(WorkoutVO workoutVO) {
        workoutService.updateWorkout(workoutVO);
        return "redirect:/workout/list";
    }
}