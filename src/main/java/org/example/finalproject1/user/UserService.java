package org.example.finalproject1.user;
import org.example.finalproject1.diet.DietVO;

import java.util.List;

public interface UserService {

    public int saveUser(UserVO userVO);
    public int updateUser(UserVO userVO);
    public int deleteUser(int user_id);

    public UserVO getUserByNickname(String nickname);
    public UserVO getUser(int user_id);
    public int getUserCnt();
    public List<UserVO> getUserList();

    // public int getTodayUserCalories();
}