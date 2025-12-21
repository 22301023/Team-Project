package org.example.finalproject1.diet;

import org.example.finalproject1.AiService;
import org.example.finalproject1.user.UserVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.multipart.MultipartFile;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
@RequestMapping("/diet")
public class DietController {

    @Autowired
    private AiService aiService;
    @Autowired
    private DietService dietService;

    @RequestMapping(value = "/upload", method = RequestMethod.GET)
    public String uploadPage() {
        return "diet/upload_form";
    }

    @RequestMapping(value = "/analyze", method = RequestMethod.POST)
    @ResponseBody
    public DietVO analyzeDiet(@RequestParam("file") MultipartFile file) {
        try {
            if (file.isEmpty()) {
                return null;
            }

            System.out.println("AI 분석 시작...");
            DietVO result = aiService.analyzeFoodImage(file);
            System.out.println("분석 결과: " + result.toString());

            return result;

        } catch (Exception e) {
            e.printStackTrace();
            return new DietVO();
        }
    }

    @RequestMapping(value = "/save", method = RequestMethod.POST)
    public String saveDiet(DietVO dietVO, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("user");
        dietVO.setUserId(user.getUser_id());
        dietService.saveDiet(dietVO);

        // 관리자 계정이면 관리자 다이어트 리스트로 보내기
        if(user.getNickname().equals("admin") && user.getPassword().equals("admin1234")) return "redirect:/diet/adminList";
        else return "redirect:/diet/list";
    }

    @RequestMapping(value = "/adminList", method = RequestMethod.GET)
    public String dietAdminList(Model model, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("user");
        List<DietVO> list = dietService.getDietList(user.getUser_id());
        model.addAttribute("dietList", list);
        return "diet/adminList";
    }

    @RequestMapping(value = "/list", method = RequestMethod.GET)
    public String dietList(Model model, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("user");
        List<DietVO> list = dietService.getDietList(user.getUser_id());
        model.addAttribute("dietList", list);
        return "diet/list";
    }

    @RequestMapping(value = "/delete/{dietId}", method = RequestMethod.GET)
    public String deleteDiet(@PathVariable("dietId") int dietId) {
        dietService.deleteDiet(dietId); // 서비스 내부 쿼리가 diet_id를 사용하는지 확인
        return "redirect:/diet/list";
    }

    @RequestMapping(value = "/edit/{id}", method = RequestMethod.GET)
    public String editPage(@PathVariable("id") int id, Model model) {
        DietVO vo = dietService.getDiet(id);
        model.addAttribute("diet", vo);
        return "diet/edit_form";
    }

    @RequestMapping(value = "/edit/save", method = RequestMethod.POST)
    public String editDiet(DietVO dietVO, HttpSession session) { // 1. HttpSession 추가

        UserVO user = (UserVO) session.getAttribute("user");

        if (user == null) {
            return "redirect:/auth/login";
        }

        dietVO.setUserId(user.getUser_id());
        dietService.updateDiet(dietVO);

        return "redirect:/diet/list";
    }
}