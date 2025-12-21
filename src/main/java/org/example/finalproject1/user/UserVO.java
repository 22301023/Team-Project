package org.example.finalproject1.user;

import java.sql.Timestamp;

public class UserVO {
    private int userId;
    private String email;
    private String password;
    private String nickname;

    private double current_weight;

    private String gender;
    private int age;
    private double height;

    private Timestamp created_at;
    private double goal_consumeKcal;
    private double goal_intakeKcal;


    public UserVO(){};
    public UserVO(int user_id, String email, String password) {}


    public String getGender() { return gender; }
    public void setGender(String gender) { this.gender = gender; }

    public int getAge() { return age; }
    public void setAge(int age) { this.age = age; }

    public double getHeight() { return height; }
    public void setHeight(double height) { this.height = height; }

    public int getUser_id() { return userId; }
    public void setUser_id(int user_id) { this.userId = user_id; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email = email; }

    public String getPassword() { return password; }
    public void setPassword(String password) { this.password = password; }

    public String getNickname() { return nickname; }
    public void setNickname(String nickname) { this.nickname = nickname; }

    public double getCurrent_weight() { return current_weight; }
    public void setCurrent_weight(double current_weight) {
        this.current_weight = current_weight;
        this.goal_consumeKcal = current_weight * 23; //(남자와 여자 사이)
        this.goal_intakeKcal = goal_consumeKcal * 25;
    }

    public Timestamp getCreated_at() { return created_at; }
    public void setCreated_at(Timestamp created_at) { this.created_at = created_at; }
}
