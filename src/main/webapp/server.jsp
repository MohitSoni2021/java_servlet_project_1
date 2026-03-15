<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.sql.Connection, java.sql.PreparedStatement, java.sql.ResultSet" %>
<%@ page import="com.user.DBconnection" %>

<%-- Server-side: fetch all students before rendering the page --%>
<%
    java.util.List<java.util.Map<String, Object>> students = new java.util.ArrayList<>();
    String errorMsg = null;

    try (
        Connection conn = DBconnection.getConnection();
        PreparedStatement ps = conn.prepareStatement("SELECT * FROM users ORDER BY id ASC");
        ResultSet rs = ps.executeQuery()
    ) {
        while (rs.next()) {
            java.util.Map<String, Object> row = new java.util.LinkedHashMap<>();
            row.put("id",    rs.getInt("id"));
            row.put("name",  rs.getString("name"));
            row.put("marks", rs.getInt("marks"));
            students.add(row);
        }
    } catch (Exception e) {
        errorMsg = e.getMessage();
    }
%>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Students — Server Page</title>
    <script src="https://cdn.jsdelivr.net/npm/@tailwindcss/browser@4"></script>
</head>
<body class="bg-gray-50 min-h-screen font-sans text-gray-800">

    <!-- Header -->
    <header class="bg-white border-b border-gray-200 shadow-sm">
        <div class="max-w-4xl mx-auto px-6 py-4">
            <h1 class="text-2xl font-bold text-indigo-600 tracking-tight">Students — Server Rendered</h1>
            <p class="text-sm text-gray-400 mt-0.5">Data fetched directly from the database via JSP</p>
        </div>
    </header>

    <main class="max-w-4xl mx-auto px-6 py-8">

        <%-- Error banner --%>
        <% if (errorMsg != null) { %>
        <div class="mb-6 bg-red-50 border border-red-200 text-red-600 text-sm rounded-xl px-5 py-4">
            <strong>Database error:</strong> <%= errorMsg %>
        </div>
        <% } %>

        <!-- Stats bar -->
        <div class="mb-6 flex items-center gap-4">
            <span class="inline-flex items-center gap-1.5 bg-indigo-50 text-indigo-700 text-sm font-medium px-4 py-1.5 rounded-full border border-indigo-100">
                Total students:
                <strong><%= students.size() %></strong>
            </span>
        </div>

        <!-- Students table -->
        <div class="bg-white rounded-2xl border border-gray-200 shadow-sm overflow-hidden">
            <% if (students.isEmpty() && errorMsg == null) { %>
            <div class="px-6 py-12 text-center text-gray-400">
                <p class="text-base font-medium text-gray-500">No students found</p>
                <p class="text-sm mt-1">Add students from the <a href="index.jsp" class="text-indigo-500 hover:underline">home page</a>.</p>
            </div>
            <% } else { %>
            <table class="w-full text-sm">
                <thead class="bg-gray-50 text-gray-500 uppercase text-xs tracking-wide border-b border-gray-100">
                    <tr>
                        <th class="px-6 py-3 text-left font-medium">ID</th>
                        <th class="px-6 py-3 text-left font-medium">Name</th>
                        <th class="px-6 py-3 text-left font-medium">Marks</th>
                        <th class="px-6 py-3 text-left font-medium">Grade</th>
                    </tr>
                </thead>
                <tbody class="divide-y divide-gray-100">
                    <%
                        int rowIndex = 0;
                        for (java.util.Map<String, Object> student : students) {
                            int    id    = (int)    student.get("id");
                            String name  = (String) student.get("name");
                            int    marks = (int)    student.get("marks");

                            // Compute grade
                            String grade, gradeColor;
                            if (marks >= 90) { grade = "A+"; gradeColor = "text-emerald-600 bg-emerald-50"; }
                            else if (marks >= 75) { grade = "A";  gradeColor = "text-green-600 bg-green-50"; }
                            else if (marks >= 60) { grade = "B";  gradeColor = "text-blue-600 bg-blue-50"; }
                            else if (marks >= 45) { grade = "C";  gradeColor = "text-yellow-600 bg-yellow-50"; }
                            else                  { grade = "F";  gradeColor = "text-red-600 bg-red-50"; }

                            String rowBg = (rowIndex++ % 2 == 0) ? "bg-white" : "bg-gray-50/50";
                    %>
                    <tr class="<%= rowBg %> hover:bg-indigo-50/40 transition-colors">
                        <td class="px-6 py-3.5 text-gray-400 font-mono text-xs">#<%= id %></td>
                        <td class="px-6 py-3.5 font-medium text-gray-800"><%= name %></td>
                        <td class="px-6 py-3.5 text-gray-600"><%= marks %></td>
                        <td class="px-6 py-3.5">
                            <span class="inline-block px-2.5 py-0.5 rounded-full text-xs font-semibold <%= gradeColor %>">
                                <%= grade %>
                            </span>
                        </td>
                    </tr>
                    <% } %>
                </tbody>
            </table>
            <% } %>
        </div>

        <!-- Back link -->
        <div class="mt-6 text-sm text-gray-400">
            &larr; <a href="index.jsp" class="text-indigo-500 hover:text-indigo-700 hover:underline">Back to home</a>
        </div>

    </main>

</body>
</html>