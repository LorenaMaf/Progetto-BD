import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.sql.Statement;

public class connessione {
   // Connection con URL, username and password
	static final String JDBC_DRIVER = "com.mysql.jdbc.Driver";
	private static final String URL = "jdbc:mysql://localhost:3306/fantasyevent";
	private static final String USERNAME = "root";
	private static final String PASSWORD = "?";

	public static void main(String[] args) throws Exception {
		Connection conn = null;
 	    Statement stmt = null;
 	    
 	    // Connecting to the database...
 	    try (Connection connection = DriverManager.getConnection(URL, USERNAME, PASSWORD)) {
 	    	Class.forName(JDBC_DRIVER);
 	    	System.out.println("Connecting to database...");
 	    	conn = DriverManager.getConnection(URL, USERNAME, PASSWORD);
 	    	System.out.println("Creating statement...");
 	    	stmt = conn.createStatement();


    	    stmt.close();
    	    conn.close();
 	    } catch (SQLException ex) {
 	    	System.out.println("Error connecting to the database: " + ex.getMessage());
 	    }
	}
}
