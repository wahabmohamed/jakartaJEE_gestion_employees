package DAO;



import src.database.ConnectionDB;
import src.modules.Employee;
import src.modules.FicheSalaire;

import java.sql.SQLException;
import java.util.List;

public class ConexionDB {
    private ConnectionDB connectionDB;

    public ConexionDB(ConnectionDB connectionDB) {
        this.connectionDB = connectionDB;
    }


    // Delegate method for adding an employee
    public boolean addEmployee(Employee employee) {
        return connectionDB.add(employee);
    }

    // Delegate method for removing an employee
    public boolean removeEmployee(int id) {
        return connectionDB.remove(id);
    }

    // Delegate method for getting all employees
    public List<Employee> getAllEmployees() {
        return connectionDB.getAllEmploye();
    }

    // Delegate method for displaying employees
    public void displayEmployees() {
        connectionDB.display();
    }

    // Delegate method for updating an employee
    public boolean updateEmployee(Employee employee, int id) {
        return connectionDB.updateEmployee(employee, id);
    }

    // Delegate method for adding a salary slip
    public boolean addSalaire(FicheSalaire ficheSalaire) throws SQLException {
        return connectionDB.add_salaire(ficheSalaire);
    }

    // Delegate method for getting all salary slips
    public List<FicheSalaire> getAllSalaires() {
        return connectionDB.getAllSalaire();
    }

    // Delegate method for displaying salary slips
    public void displaySalaires() {
        connectionDB.display_salaire();
    }




}
