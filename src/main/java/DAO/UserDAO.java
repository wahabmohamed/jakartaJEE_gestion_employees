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



        String query = "INSERT INTO user (username, email, age, password, address, role,matricule) VALUES (?, ?, ?, ?, ?, ?,?)";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getEmail());
            stmt.setInt(3, user.getAge());
            stmt.setString(4, user.getPassword());
            stmt.setString(5, user.getAddress());
            stmt.setString(6, "user"); // Default role
            stmt.setInt(7,user.getMatricule());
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
                user.setMatricule(rs.getInt("matricule"));
                users.add(user);
            }
        } catch (SQLException e) {
            System.err.println("Error fetching users: " + e.getMessage());
        }
        return users;
    }


    // Method to authenticate a user
    public UserBean authenticateUser(String username, String password) {
        String query = "SELECT userID, username, email, age, password, address, role, matricule FROM user WHERE username = ? AND password = ?";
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
                    user.setMatricule(rs.getInt("matricule")); // Set matrucule
                    return user;
                }
            }
        } catch (SQLException e) {
            System.err.println("Error authenticating user: " + e.getMessage());
        }
        return null;
    }


    public Employee getEmployeeDetails(int matrucule) {
        System.out.println("Querying employee with matricule: " + matrucule);
        String query = "SELECT * FROM employee WHERE matricule = ?";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setInt(1, matrucule);
            try (ResultSet rs = stmt.executeQuery()) {
                if (rs.next()) {
                    Employee employee = new Employee(
                            rs.getInt("matricule"),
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


    // Method to update an existing user
    public boolean updateUser(UserBean user) {
        String query = "UPDATE user SET username = ?, email = ?, age = ?, address = ?, matricule = ? WHERE userID = ?";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setString(1, user.getUsername());
            stmt.setString(2, user.getEmail());
            stmt.setInt(3, user.getAge());
            stmt.setString(4, user.getAddress());
            stmt.setInt(5, user.getMatricule());
            stmt.setInt(6, user.getUserID());

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("Error updating user: " + e.getMessage());
            return false;
        }
    }

    // Method to delete a user by ID
    public boolean deleteUser(int userID) {
        String query = "DELETE FROM user WHERE userID = ?";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setInt(1, userID);

            int rowsAffected = stmt.executeUpdate();
            return rowsAffected > 0;
        } catch (SQLException e) {
            System.err.println("Error deleting user: " + e.getMessage());
            return false;
        }
    }

    // Method to get a single user by ID (for update)
    public UserBean getUserById(int userID) {
        String query = "SELECT * FROM user WHERE userID = ?";
        try (PreparedStatement stmt = connectionDB.getConnection().prepareStatement(query)) {
            stmt.setInt(1, userID);

            try (var rs = stmt.executeQuery()) {
                if (rs.next()) {
                    UserBean user = new UserBean();
                    user.setUserID(rs.getInt("userID"));
                    user.setUsername(rs.getString("username"));
                    user.setEmail(rs.getString("email"));
                    user.setAge(rs.getInt("age"));
                    user.setAddress(rs.getString("address"));
                    user.setMatricule(rs.getInt("matricule"));
                    return user;
                }
            }
        } catch (SQLException e) {
            System.err.println("Error fetching user: " + e.getMessage());
        }
        return null;
    }



}
