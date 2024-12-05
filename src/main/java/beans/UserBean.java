package beans;

import java.io.Serializable;

public class UserBean implements Serializable {

    private  int userID;
    private String username;
    private String email;
    private int age;
    private String password;
    private String address;
    private String role;

    // ma9aditlax add dyala
    private int matrucule;

    public int getMatrucule() {
        return matrucule;
    }

    public void setMatrucule(int matrucule) {
        this.matrucule = matrucule;
    }

    public String getRole() {
        return role;
    }

    public void setRole(String role) {
        this.role = role;
    }

    public UserBean() {
        // Public no-arg constructor
    }

    public int getUserID() {
        return userID;
    }

    public void setUserID(int userID) {
        this.userID = userID;
    }

    public String getUsername() {
        return username;
    }

    public void setUsername(String username) {
        this.username = username;
    }

    public String getEmail() {
        return email;
    }

    public void setEmail(String email) {
        this.email = email;
    }

    public int getAge() {
        return age;
    }

    public void setAge(int age) {
        this.age = age;
    }

    public String getPassword() {
        return password;
    }

    public void setPassword(String password) {
        this.password = password;
    }

    public String getAddress() {
        return address;
    }

    public void setAddress(String address) {
        this.address = address;
    }
}