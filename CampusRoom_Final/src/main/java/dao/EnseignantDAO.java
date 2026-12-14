package dao;
import model.Enseignant;import util.DBConnection;import java.sql.*;import java.util.*;
public class EnseignantDAO {
 public List<Enseignant> find(String q)throws SQLException{List<Enseignant> a=new ArrayList<>();String sql="SELECT * FROM Enseignant WHERE matricule LIKE ? OR nom LIKE ? OR departement LIKE ? OR email LIKE ? ORDER BY nom";try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement(sql)){String x="%"+(q==null?"":q.trim())+"%";for(int i=1;i<=4;i++)p.setString(i,x);try(ResultSet r=p.executeQuery()){while(r.next()){Enseignant e=new Enseignant();e.id=r.getInt("id");e.matricule=r.getString("matricule");e.nom=r.getString("nom");e.departement=r.getString("departement");e.email=r.getString("email");a.add(e);}}}return a;}
 public List<Enseignant> all()throws SQLException{return find("");}
 public void insert(Enseignant e)throws SQLException{try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement("INSERT INTO Enseignant(matricule,nom,departement,email) VALUES(?,?,?,?)")){bind(p,e);p.executeUpdate();}}
 public void update(Enseignant e)throws SQLException{try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement("UPDATE Enseignant SET matricule=?,nom=?,departement=?,email=? WHERE id=?")){bind(p,e);p.setInt(5,e.id);if(p.executeUpdate()==0)throw new SQLException("Enseignant introuvable.");}}
 private void bind(PreparedStatement p,Enseignant e)throws SQLException{p.setString(1,e.matricule);p.setString(2,e.nom);p.setString(3,e.departement);p.setString(4,e.email);}
 public void delete(int id)throws SQLException{try(Connection c=DBConnection.getConnection();PreparedStatement p=c.prepareStatement("DELETE FROM Enseignant WHERE id=?")){p.setInt(1,id);p.executeUpdate();}}
}
