
package com.user;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

import javax.servlet.ServletException;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
public class StudentServlet extends HttpServlet {

    // Handle GET request - Fetch all students
    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");

        String sql_query = "SELECT * FROM users";

        try (
            Connection connection = DBconnection.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(sql_query);
            ResultSet res = preparedStatement.executeQuery();
            PrintWriter out = response.getWriter();
        ) {

            StringBuilder json = new StringBuilder();
            json.append("[");

            boolean first = true;

            while (res.next()) {

                if (!first) {
                    json.append(",");
                }

                json.append("{");
                json.append("\"id\":").append(res.getInt("id")).append(",");
                json.append("\"name\":\"").append(res.getString("name")).append("\",");
                json.append("\"marks\":").append(res.getInt("marks"));
                json.append("}");

                first = false;
            }

            json.append("]");

            out.print(json.toString());
            out.flush();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("{\"error\":\"Failed to fetch students\"}");
        }
    }

    // Handle POST request - Insert new student
    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json;charset=UTF-8");

        String name = request.getParameter("name");
        String marksParam = request.getParameter("marks");

        if (name == null || marksParam == null) {
            response.getWriter().print("{\"error\":\"Name and marks are required\"}");
            return;
        }

        int marks = Integer.parseInt(marksParam);

        String sql_query = "INSERT INTO users (name, marks) VALUES (?, ?)";

        try (
            Connection connection = DBconnection.getConnection();
            PreparedStatement preparedStatement = connection.prepareStatement(sql_query);
            PrintWriter out = response.getWriter();
        ) {

            preparedStatement.setString(1, name);
            preparedStatement.setInt(2, marks);

            int rowsAffected = preparedStatement.executeUpdate();

            if (rowsAffected > 0) {
                out.print("{\"message\":\"Student added successfully\"}");
            } else {
                out.print("{\"message\":\"Failed to add student\"}");
            }

            out.flush();

        } catch (Exception e) {
            e.printStackTrace();
            response.getWriter().print("{\"error\":\"Database error\"}");
        }
    }
}
