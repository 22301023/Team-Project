package org.example.finalproject1.user;

import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.web.bind.annotation.*;

import javax.servlet.http.HttpSession;

@Controller
@RequestMapping("/login")
public class LoginController {

    @Autowired
    UserServiceImpl userService;

    @GetMapping("/auth/login")
    String login_form() {
        return "login";
    }

    @PostMapping("/auth/login_ok")
    String login_ok(HttpSession session,  @ModelAttribute UserVO userVO) { // form에서 전송한 데이터가 담긴 userVO 객체

        // 1단계
        // 현재 세션에 "user"라는 이름의 정보가 이미 있는지 확인합니다.
        // 의미: 만약 다른 사용자가 로그인되어 있거나 기존 로그인 정보가 남아있다면,
        // 새로운 로그인을 위해 기존 정보를 지웁니다.
        // 즉, 로그인 시도 시 이전 세션을 깨끗이 비우는 과정
        UserVO userinfo = (UserVO)session.getAttribute("user");
        if(userinfo != null){
            session.removeAttribute("user");
        }

        // 2단계
        // 전달된 userVO(사용자가 입력한 아이디/비번 객체)가 비어있는지 확인
        if(userVO == null) return "auth/login";


        // 3단계
        // 아이디 및 비밀번호 비교 (인증)
        if(userVO.getNickname().equals("admin") && userVO.getPassword().equals("admin1234") ){ // 관리자 계정
            session.setAttribute("user",userVO);
            return "redirect:/adminPage"; // 4단계: 로그인 성공 시 처리
        }
        UserVO realVO = userService.getUserByNickname(userVO.getNickname());
        if(realVO == null) {
            System.out.println("loginError: 일치하는 닉네임이 없습니다.");
            return "redirect:/auth/login?msg=loginfaal_noNickname"; // 일치하는 계정이 없다
        }
        else if(realVO.getPassword().equals(userVO.getPassword()) ){ // 일반회원계정
            session.setAttribute("user",userVO);
            return "redirect:/homepage"; // 4단계: 로그인 성공 시 처리
        }
        else {
            System.out.println("loginError: 패스워드가 일치하지 않습니다.");
            return "redirect:/auth/login?msg=loginfail";
        }
    }

    // 로그아웃 하는 부분
    @RequestMapping(value="/auth/logout")
    public String logout(HttpSession session) {
        session.invalidate();
        return "redirect:/auth/login";
    }
}