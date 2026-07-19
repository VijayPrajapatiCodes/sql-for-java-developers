import java.sql.*;

public class BatchProcessingDemo {

    public static void main(String[] args) {

        String url = "jdbc:mysql://localhost:3306/studentdb";
        String user = "root";
        String password = "root";

        String sql =
                "INSERT INTO students(name, age, email) VALUES (?, ?, ?)";

        try (
                Connection con =
                        DriverManager.getConnection(url, user, password);

                PreparedStatement ps =
                        con.prepareStatement(sql)
        ) {

            con.setAutoCommit(false);

            for (int i = 1; i <= 5; i++) {

                ps.setString(1, "Student " + i);
                ps.setInt(2, 18 + i);
                ps.setString(3, "student" + i + "@gmail.com");

                ps.addBatch();
            }

            int[] result = ps.executeBatch();

            con.commit();

            System.out.println("Inserted Records: " + result.length);

        } catch (SQLException e) {

            e.printStackTrace();

        }

    }

}