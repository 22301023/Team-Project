//package org.example.finalproject1.user;
//
//import org.example.finalproject1.AiService;
//import org.example.finalproject1.diet.DietVO;
//import org.springframework.beans.factory.annotation.Autowired;
//import org.springframework.stereotype.Controller;
//import org.springframework.ui.Model;
//import org.springframework.web.bind.annotation.*;
//import org.springframework.web.multipart.MultipartFile;
//
//import java.util.List;
//
//@Controller
//@RequestMapping("/user")
//public class DietController {
//
//    @Autowired
//    private AiService aiService;
//    @Autowired
//    private UserService dietService;
//
//    @RequestMapping(value = "/upload", method = RequestMethod.GET)
//    public String uploadPage() {
//        return "diet/upload_form";
//    }
//
//    @RequestMapping(value = "/analyze", method = RequestMethod.POST)
//    @ResponseBody
//    public DietVO analyzeDiet(@RequestParam("file") MultipartFile file) {
//        try {
//            if (file.isEmpty()) {
//                return null;
//            }
//
//            System.out.println("AI 분석 시작...");
//            DietVO result = aiService.analyzeFoodImage(file);
//            System.out.println("분석 결과: " + result.toString());
//
//            return result;
//
//        } catch (Exception e) {
//            e.printStackTrace();
//            return new DietVO();
//        }
//    }
//
//    @RequestMapping(value = "/save", method = RequestMethod.POST)
//    public String saveDiet(DietVO dietVO) {
//        dietService.saveDiet(dietVO);
//        return "redirect:/diet/list";
//    }
//
//    @RequestMapping(value = "/list", method = RequestMethod.GET)
//    public String dietList(Model model) {
//        List<DietVO> list = dietService.getDietList();
//        model.addAttribute("dietList", list);
//        return "diet/list";
//    }
//
//    @RequestMapping(value = "/delete/{id}", method = RequestMethod.GET)
//    public String deleteDiet(@PathVariable("id") int id) {
//        dietService.deleteDiet(id);
//        return "redirect:/diet/list";
//    }
//
//    @RequestMapping(value = "/edit/{id}", method = RequestMethod.GET)
//    public String editPage(@PathVariable("id") int id, Model model) {
//        DietVO vo = dietService.getDiet(id);
//        model.addAttribute("diet", vo);
//        return "diet/edit_form";
//    }
//
//    @RequestMapping(value = "/edit/save", method = RequestMethod.POST)
//    public String editDiet(DietVO dietVO) {
//        dietService.updateDiet(dietVO);
//        return "redirect:/diet/list";
//    }
//}