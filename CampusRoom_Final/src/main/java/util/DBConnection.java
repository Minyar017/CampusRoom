package util;
import java.sql.*;
public final class DBConnection {
 private static final String URL=System.getenv().getOrDefault("CAMPUSROOM_DB_URL","jdbc:mysql://localhost:3306/campusroom?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true");
 private static final String USER=System.getenv().getOrDefault("CAMPUSROOM_DB_USER","root");
 private static final String PASS=System.getenv().getOrDefault("CAMPUSROOM_DB_PASSWORD","");
 private DBConnection(){}
 public static Connection getConnection() throws SQLException { return DriverManager.getConnection(URL,USER,PASS); }
 public static void test() throws SQLException { try(Connection c=getConnection()){if(!c.isValid(3)) throw new SQLException("Connexion MySQL invalide.");} }
}
