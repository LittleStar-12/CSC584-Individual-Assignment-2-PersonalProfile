
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;

/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
/**
 *
 * @author nurna
 */
public class DBConnection {

    //Database connection 
    private static final String URL = "jdbc:derby://localhost:1527/StudentProfilesDB";

    private static final String USER = "app";
    private static final String PASSWORD = "app";

    //Method to establish connection
    public static Connection getConnection()
            throws ClassNotFoundException, SQLException {

        //Load JDBC driver
        Class.forName("org.apache.derby.jdbc.ClientDriver");

        //Establish & return database connection
        return DriverManager.getConnection(URL, USER, PASSWORD);
    }
}
