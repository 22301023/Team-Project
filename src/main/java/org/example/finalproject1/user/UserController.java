package org.example.finalproject1.user;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.PathVariable;
import org.springframework.web.bind.annotation.RequestMapping;

import javax.servlet.http.HttpSession;
import java.util.List;

@Controller
public class UserController {

    @Autowired
    private UserService userService;

    @RequestMapping("/adminPage")
    public String adminPage(HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("user");

        if (user == null || !user.getNickname().equals("admin")) {
            return "redirect:/auth/login";
        }
        return "admin/adminPage";
    }

    @RequestMapping("/admin/user/list")
    public String userList(Model model, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("user");
        if (user == null || !user.getNickname().equals("admin")) {
            return "redirect:/auth/login";
        }

        List<UserVO> list = userService.getUserList();
        model.addAttribute("userList", list);

        return "admin/user_list";
    }

    @RequestMapping("/admin/user/delete/{id}")
    public String deleteUser(@PathVariable("id") int id, HttpSession session) {
        UserVO user = (UserVO) session.getAttribute("user");

        if (user != null && user.getNickname().equals("admin")) {
            userService.deleteUser(id);
        }

        return "redirect:/admin/user/list";
    }
}