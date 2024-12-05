package DAO;

import beans.UserBean;
import src.database.ConnectionDB;
import src.modules.Employee;
import src.modules.FicheSalaire;

import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import java.util.List;

public class UserDAO {
    private ConnectionDB connectionDB;

    public UserDAO(ConnectionDB connectionDB) {
        this.connectionDB = connectionDB;
    }

    // Method to add a new user
    public boolean addUser(UserBean user) {



        String query = "INSERT INTO user (username, email, age, password, address, role) VALUES (?, ?, ?, ?, ?, ?)";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getEmail());
            stmt.setInt(3, user.getAge());
            stmt.setString(4, user.getPassword());
            stmt.setString(5, user.getAddress());
            stmt.setString(6, "user"); // Default role
            stmt.executeUpdate();
            return true;
        } catch (SQLException e) {
            System.err.println("Error adding user: " + e.getMessage());
            return false;
        }
    }


    // Method to retrieve all users
    public List<UserBean> getAllUsers() {
        List<UserBean> users = new ArrayList<>();
        String query = "SELECT * FROM user";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query);
             ResultSet rs = stmt.executeQuery()) {
            while (rs.next()) {
                UserBean user = new UserBean();
                user.setUserID(rs.getInt("userID"));
                user.setUsername(rs.getString("username"));
                user.setEmail(rs.getString("email"));
                user.setAge(rs.getInt("age"));
                user.setPassword(rs.getString("password"));
                user.setAddress(rs.getString("address"));
                user.setRole(rs.getString("role")); // Set role
                users.add(user);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching users: " + e.getMessage());
        }
        return users;
    }


    // Method to authenticate a user
    public UserBean authenticateUser(String username, String password) {
        String query = "SELECT userID, username, email, age, password, address, role, matrucule FROM user WHERE username = ? AND password = ?";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setString(1, username);
            stmt.setString(2, password);

            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    UserBean user = new UserBean();
                    user.setUserID(rs.getInt("userID"));
                    user.setUsername(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setAge(rs.getInt("age"));
                    user.setPassword(rs.getString("password"));
                    user.setAddress(rs.getString("address"));
                    user.setRole(rs.getString("role"));
                    user.setMatrucule(rs.getInt("matrucule")); // Set matrucule
                    return user;
                }
            }
        } catch (SQLException e) {
            System.err.println("Error authenticating user: " + e.getMessage());
        }
        return null;
    }


    public Employee getEmployeeDetails(int matrucule) {
        System.out.println("Querying employee with matrucule: " + matrucule);
        String query = "SELECT * FROM employee WHERE matrucule = ?";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setInt(1, matrucule);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Employee employee = new Employee(
                            rs.getInt("matrucule"),
                            rs.getString("nom"),
                            rs.getString("prenom"),
                            rs.getString("addresse")
                    );
                    System.out.println("Employee retrieved from data base is : " + employee);
                    return employee;
                }
            }
        } catch (SQLException e) {
            System.err.println("Error fetching employee details: " + e.getMessage());
        }
        return null;
    }


    public List<FicheSalaire> getFichesSalaireByEmployee(int matrucule) {
        List<FicheSalaire> fiches = new ArrayList<>();
        String query = "SELECT * FROM salaire WHERE for_employee = ?";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setInt(1, matrucule);
            try (ResultSet rs = stmt.executeQuery()) {
                while (rs.next()) {
                    FicheSalaire fiche = new FicheSalaire(
                            rs.getInt("numFiche"),
                            rs.getDate("dateFiche"),
                            rs.getInt("nbHeures"),
                            rs.getDouble("tauxHeure"),
                            rs.getDouble("montantBrut"),
                            rs.getDouble("taxes"),
                            rs.getDouble("montantNet"),
                            rs.getInt("for_employee")
                    );
                    fiches.add(fiche);
                }
            }
        } catch (SQLException e) {
            System.err.println("Error fetching fiches salaire: " + e.getMessage());
        }
        return fiches;
    }





}
