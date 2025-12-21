package org.example.finalproject1.user;

import org.example.finalproject1.user.UserDAO;
import org.example.finalproject1.user.UserService;
import org.example.finalproject1.user.UserVO;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;

import java.util.List;

@Service
public class UserServiceImpl implements UserService {

    @Autowired
    private UserDAO userDAO;

    @Override
    public int saveUser(UserVO dietVO) {
        System.out.println("UserServiceImpl 실행: DB 저장 로직 수행");
        return userDAO.insertUser(dietVO);
    }
    @Override
    public int updateUser(UserVO userVO) {
        return userDAO.updateUser(userVO);
    }
    @Override
    public int deleteUser(int user_id) {
        return userDAO.deleteUser(user_id);
    }


    @Override
    public UserVO getUserByNickname(String nickname) {
        return userDAO.getUserByNickname(nickname);
    }
    @Override
    public UserVO getUser(int user_id) {
        return userDAO.getUser(user_id);
    }
    @Override
    public int getUserCnt() {
        return userDAO.getUserCnt();
    }
    @Override
    public List<UserVO> getUserList() {
        return userDAO.getUserList();
    }
/*
    @Override
    public int getTodayDietCalories() {
        return dietDAO.getTodayDietCalories();
    }

 */



}
