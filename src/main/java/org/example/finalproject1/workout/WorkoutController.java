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

    @RequestMapping(value = "/analyze", method = RequestMethod.POST)
    @ResponseBody
    public WorkoutVO analyzeWorkout(@RequestParam("text") String text, HttpSession session) { // HttpSession 추가!
        try {
            System.out.println("AI 운동 분석 요청: " + text);

            // 세션에서 유저 정보 가져오기
            UserVO user = (UserVO) session.getAttribute("user");

            if (user != null) {
                System.out.println("사용자 정보 포함 분석: " + user.getNickname() + " (" + user.getCurrent_weight() + "kg)");
            }

            // AI 서비스에 텍스트와 유저 정보 함께 전달
            WorkoutVO result = aiService.analyzeWorkoutText(text, user);

            result.setDescription(text); // 원본 텍스트도 VO에 담아서 반환
            return result;

        } catch (Exception e) {
            e.printStackTrace();
            return new WorkoutVO(); // 에러 시 빈 객체 반환
        }
    }

    // 3. 저장 (여기가 핵심 수정 부분입니다!)
    @RequestMapping(value = "/save", method = RequestMethod.POST)
    public String saveWorkout(WorkoutVO workoutVO, HttpSession session) {
        // 세션에서 로그인한 사용자 정보 가져오기
        // (LoginController에서 session.setAttribute("login", userVO) 했다고 가정)
        Object loginUser = session.getAttribute("user");

        UserVO user = (UserVO) loginUser;


        workoutVO.setUserId(user.getUser_id()); // 로그인한 사용자의 ID를 VO에 심어줌
        workoutService.saveWorkout(workoutVO);


        // 관리자 계정이면 관리자 워크아웃 리스트로 보내기
        if(user.getNickname().equals("admin") && user.getPassword().equals("admin1234")) return "redirect:/workout/adminList";
        else return "redirect:/workout/list";

    }

    // 4. 목록 조회
    @RequestMapping(value = "/adminList", method = RequestMethod.GET)
    public String workoutAdminList(Model model, HttpSession session) {
        // 1. 세션에서 로그인 정보 가져오기
        UserVO user = (UserVO) session.getAttribute("user");


        // 3. 사용자 ID(user.getUserId())를 넘겨서 해당 유저의 리스트만 가져오기
        List<WorkoutVO> list = workoutService.getWorkoutList(user.getUser_id());

        model.addAttribute("workoutList", list);
        return "workout/adminList";
    }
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