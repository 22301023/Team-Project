package org.example.finalproject1.user;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/auth")
public class LoginController {

    @Autowired
    UserServiceImpl userService;

    @GetMapping("/login")
    String login_form() {
        return "auth/login";
    }

    @PostMapping("/login_ok")
    String login_ok(HttpSession session, @ModelAttribute UserVO userVO) {

        UserVO userinfo = (UserVO) session.getAttribute("user");
        if (userinfo != null) {
            session.removeAttribute("user");
        }

        if (userVO == null) return "auth/login";

        if (userVO.getNickname().equals("admin") && userVO.getPassword().equals("admin1234")) {
            session.setAttribute("user", userVO);
            return "redirect:/adminPage";
        }

        UserVO realVO = userService.getUserByNickname(userVO.getNickname());

        if (realVO == null) {
            System.out.println("loginError: 일치하는 닉네임이 없습니다.");
            return "redirect:/auth/login?msg=loginfaal_noNickname";
        }
        else if (realVO.getPassword().equals(userVO.getPassword())) {
            session.setAttribute("user", realVO);

            return "redirect:/homepage";
        }
        else {
            System.out.println("loginError: 패스워드가 일치하지 않습니다.");
            return "redirect:/auth/login?msg=loginfail";
        }
    }

    @RequestMapping(value = "/logout")
    public String logout_function(HttpSession session) {
        session.invalidate();
        return "redirect:/auth/login";
    }

    @GetMapping("/signup")
    public String signup_form() {
        return "auth/signup";
    }

    @PostMapping("/signup_ok")
    String signup_ok(HttpSession session, @ModelAttribute UserVO userVO) {
        userService.saveUser(userVO);
        return "redirect:/auth/login?msg=signupfaal";
    }
}