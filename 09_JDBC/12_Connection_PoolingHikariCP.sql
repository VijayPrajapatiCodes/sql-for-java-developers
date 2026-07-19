import com.zaxxer.hikari.HikariConfig;
import com.zaxxer.hikari.HikariDataSource;

import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

public class HikariDemo {

    public static void main(String[] args) {

        HikariConfig config = new HikariConfig();

        config.setJdbcUrl("jdbc:mysql://localhost:3306/studentdb");
        config.setUsername("root");
        config.setPassword("root");

        config.setMaximumPoolSize(10);

        HikariDataSource dataSource =
                new HikariDataSource(config);

        String sql = "SELECT * FROM students";

        try (
                Connection con = dataSource.getConnection();
                PreparedStatement ps = con.prepareStatement(sql);
                ResultSet rs = ps.executeQuery()
        ) {

            while (rs.next()) {

                System.out.println(
                        rs.getInt("id") + " " +
                        rs.getString("name")
                );

            }

        } catch (Exception e) {

            e.printStackTrace();

        } finally {

            dataSource.close();

        }

    }

}