package com.tap.utility;

import java.io.IOException;
import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.SQLException;
import java.util.Properties;

public class DBConnection {

    static Connection connection;

    public static Connection getConnection() {
        try {
            // 1. Try environment variables first (used on Render cloud hosting)
            String url      = System.getenv("DB_URL");
            String username = System.getenv("DB_USERNAME");
            String password = System.getenv("DB_PASSWORD");

            // 2. Fallback: read from db.properties file (used for local development)
            if (url == null || url.isEmpty()) {
                Properties props = new Properties();
                InputStream input = DBConnection.class.getClassLoader()
                        .getResourceAsStream("db.properties");
                if (input != null) {
                    props.load(input);
                    url      = props.getProperty("DB_URL");
                    username = props.getProperty("DB_USERNAME");
                    password = props.getProperty("DB_PASSWORD");
                }
            }

            Class.forName("com.mysql.cj.jdbc.Driver");
            connection = DriverManager.getConnection(url, username, password);

        } catch (ClassNotFoundException e) {
            e.printStackTrace();
        } catch (SQLException e) {
            e.printStackTrace();
        } catch (IOException e) {
            e.printStackTrace();
        }

        return connection;
    }
}


