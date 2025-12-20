package org.example.finalproject1.user;

import java.sql.Timestamp;

public class UserVO {
    private int user_id;
    private String email;
    private String password;
    private String nickname;

    // DB의 decimal(5,2)는 Java의 double
    private double current_weight;
    private double goal_weight;

    // DB의 datetime은 Java의 Timestamp로 처리했습니다~
    private Timestamp created_at;


    public UserVO(){};
    public UserVO(int user_id, String email, String password) {}

    // Getter & Setter
    public int getUser_id() { return user_id; }
    public void setUser_id(int user_id) { this.user_id = user_id; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getNickname() { return nickname; }
    public void setNickname(String nickname) { this.nickname = nickname; }

    public double getCurrent_weight() { return current_weight; }
    public void setCurrent_weight(double current_weight) { this.current_weight = current_weight; }

    public double getGoal_weight() { return goal_weight; }
    public void setGoal_weight(double goal_weight) { this.goal_weight = goal_weight; }

    public Timestamp getCreated_at() { return created_at; }
    public void setCreated_at(Timestamp created_at) { this.created_at = created_at; }
}
