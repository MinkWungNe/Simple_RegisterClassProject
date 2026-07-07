package com.example.util;

import java.io.InputStream;
import java.sql.Connection;
import java.sql.DriverManager;
import java.util.Properties;

public class DBConnection {
    private static String url;
    private static String user;
    private static String password;
    private static String driver;

    static {
        try (InputStream input = DBConnection.class.getClassLoader().getResourceAsStream("db.properties")) {
            Properties prop = new Properties();
            if (input == null) {
                // Fallback to defaults
                url = "jdbc:mysql://localhost:3306/school?useSSL=false&allowPublicKeyRetrieval=true&useUnicode=true&characterEncoding=UTF-8";
                user = "root";
                password = "123123";
                driver = "com.mysql.cj.jdbc.Driver";
            } else {
                prop.load(input);
                url = prop.getProperty("db.url");
                user = prop.getProperty("db.username");
                password = prop.getProperty("db.password");
                driver = prop.getProperty("db.driver");
            }
            Class.forName(driver);
        } catch (Exception e) {
            e.printStackTrace();
            // Fallback to defaults in case of any exceptions
            url = "jdbc:mysql://localhost:3306/school?useSSL=false&allowPublicKeyRetrieval=true&useUnicode=true&characterEncoding=UTF-8";
            user = "root";
            password = "123123";
            driver = "com.mysql.cj.jdbc.Driver";
        }
    }

    public static Connection getConnection() throws Exception {
        return DriverManager.getConnection(url, user, password);
    }
}
