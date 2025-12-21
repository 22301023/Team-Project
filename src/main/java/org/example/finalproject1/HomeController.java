package org.example.finalproject1;

import org.example.finalproject1.diet.DietService;
import org.example.finalproject1.user.UserVO;
import org.example.finalproject1.workout.WorkoutService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.GetMapping;

import javax.servlet.http.HttpSession;

@Controller
public class HomeController {

    @Autowired
    private DietService dietService;

    @Autowired
    private WorkoutService workoutService;

    // 기본 랜딩 페이지 (로그인 전 화면 등)
    @GetMapping("/")
    public String home() {
        return "home";
    }

    // [핵심] 대시보드 페이지 (로그인 후 이동하는 곳)
    // 기존에는 그냥 페이지만 띄웠지만, 이제 데이터를 계산해서 보냅니다.
    @GetMapping("/homepage")
    public String homepage(Model model, HttpSession session) {

        // 1. 세션 검사 (로그인 안 된 유저는 튕겨내기)
        UserVO user = (UserVO) session.getAttribute("user");
        if (user == null) {
            return "redirect:/auth/login";
        }

        // 2. 사용자 신체 정보로 BMR(기초대사량) 계산 (Harris-Benedict 공식)
        double weight = user.getCurrent_weight();
        double height = user.getHeight();
        int age = user.getAge();
        String gender = user.getGender(); // "M" or "F"

        double bmr;
        // 성별에 따른 공식 적용
        if ("M".equalsIgnoreCase(gender) || "Male".equalsIgnoreCase(gender)) {
            // 남자: 88.362 + (13.397 x kg) + (4.799 x cm) - (5.677 x age)
            bmr = 88.362 + (13.397 * weight) + (4.799 * height) - (5.677 * age);
        } else {
            // 여자: 447.593 + (9.247 x kg) + (3.098 x cm) - (4.330 x age)
            bmr = 447.593 + (9.247 * weight) + (3.098 * height) - (4.330 * age);
        }

        // 3. 일일 권장 섭취량 (활동계수 1.375 적용)
        int recommendedCalories = (int) (bmr * 1.375);

        // 4. 오늘 식단/운동 기록 가져오기
        // (Service가 userId를 받도록 수정되어 있어야 합니다!)
        int userId = user.getUser_id();
        int consumedCalories = dietService.getTodayDietCalories(userId);
        int burnedCalories = workoutService.getTodayWorkoutCalories(userId);

        // 5. 순수 섭취량 (섭취 - 소모)
        int netCalories = consumedCalories - burnedCalories;

        // 6. 달성률(%) 계산
        int progressPercent = 0;
        if (recommendedCalories > 0) {
            progressPercent = (int) ((double) netCalories / recommendedCalories * 100);
        }

        // 7. 뷰(JSP)로 데이터 전달
        model.addAttribute("user", user); // 유저 정보
        model.addAttribute("recommended", recommendedCalories); // 권장
        model.addAttribute("consumed", consumedCalories);       // 섭취
        model.addAttribute("burned", burnedCalories);           // 운동 소모
        model.addAttribute("net", netCalories);                 // 순수 섭취
        model.addAttribute("percent", progressPercent);         // 게이지 퍼센트

        return "homepage";
    }
}