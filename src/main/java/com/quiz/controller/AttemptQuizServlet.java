package com.quiz.controller;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

import com.quiz.util.DBConnection;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import jakarta.servlet.http.HttpSession;

@WebServlet("/AttemptQuizServlet")
public class AttemptQuizServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws IOException, ServletException {
        int quizId = Integer.parseInt(request.getParameter("quizId"));
        try (Connection conn = DBConnection.getConnection()) {
            PreparedStatement ps = conn.prepareStatement(
                "SELECT q.id, q.questionText, q.optionA, q.optionB, q.optionC, q.optionD, q.correctOption "
                + "FROM Question q "
                + "JOIN quiz_question qq ON q.id=qq.question_id "
                + "WHERE qq.quiz_id=?");
            ps.setInt(1, quizId);
            ResultSet rs = ps.executeQuery();

            List<Map<String,Object>> questions = new ArrayList<>();
            int count = 0;
            while (rs.next()) {
                Map<String,Object> q = new HashMap<>();
                q.put("id", rs.getInt("id"));
                q.put("question_text", rs.getString("questionText"));
                q.put("option_a", rs.getString("optionA"));
                q.put("option_b", rs.getString("optionB"));
                q.put("option_c", rs.getString("optionC"));
                q.put("option_d", rs.getString("optionD"));
                q.put("correct_option", rs.getString("correctOption"));
                questions.add(q);

//                System.out.println("[AttemptQuizServlet] quizId=" + quizId + ", questionsLoaded=" + count);
//
//                  if (questions.isEmpty()) {
//                      // Helpful message when no mappings exist
//                      request.setAttribute("error", "No questions found for this quiz (quizId=" + quizId + ")");
//                      request.getRequestDispatcher("/User/UserDashboard.jsp").forward(request, response);
//                      return;

            }

            HttpSession session = request.getSession();
            session.setAttribute("quizId", quizId);
            session.setAttribute("questions", questions);

            response.sendRedirect(request.getContextPath() +"/User/QuizAttempt.jsp");
         }catch (Exception e) {
            throw new ServletException(e);
        }
    }
}

