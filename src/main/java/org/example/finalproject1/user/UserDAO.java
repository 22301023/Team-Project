package org.example.finalproject1.user;

import org.apache.ibatis.session.SqlSession;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public class UserDAO {
    @Autowired
    private SqlSession sqlSession; // MyBatis 실행 객체 [cite: 426]

    public int insertUser(UserVO vo) {
        // namespace.id 형식으로 호출
        // 매퍼 파일(user-mapper.xml) 상단에 선언한 namespace 값이 UserDAO인 것
        // insertUser는 sql문 작성할 때 사용한 id 값
        return sqlSession.insert("UserDAO.insertUser", vo);
    }
    public int deleteUser(int user_id) {
        return sqlSession.delete("UserDAO.deleteUser", user_id);
    }
    public int updateUser(UserVO vo) {
        return sqlSession.update("UserDAO.updateUser", vo);
    }
    public UserVO getUser(int user_id) {
        return sqlSession.selectOne("UserDAO.getUser", user_id);
    }
    public UserVO getUserByNickname(String nickname) {return sqlSession.selectOne("UserDAO.getUserByNickname", nickname);}
    public int getUserCnt(){
        return sqlSession.selectOne("UserDAO.getUserCnt");
    }
    public List<UserVO> getUserList() {
        return sqlSession.selectList("UserDAO.getUserList");
    }


}