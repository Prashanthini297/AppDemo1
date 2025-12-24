<%@ page import="java.util.List, com.quiz.model.Quiz, com.quiz.model.Question, com.quiz.dao.QuizDAO" %>
<%@ page contentType="text/html; charset=UTF-8" %>


<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Quizzes</title>
<style>
    body { 
    font-family: Arial; 
    padding: 20px; 
    background: #e0f7fa; 
    }
    h2 { color: #006d6f; text-align: center; }
    table { 
    width: 100%; 
    border-collapse: collapse; 
    background: 66CDAA; 
    box-shadow: 0 4px 10px rgba(0,0,0,0.1);}
    th, td { 
    border: 1px solid #20B2AA; 
    padding: 8px; 
    text-align: left; }
    th { 
    background: #008b8b; 
    color: #ffffff; }
    tr:nth-child(even) { background: #E0FFFF; }
    .pager a { 
    margin: 0 5px; 
    text-decoration: none; 
    color: #008b8b; 
    font-weight: bold; }
    .pager span { margin: 0 5px; 
    color: #004d4d; 
    font-weight: bold;}
    .question-table { 
    width: 100%; 
    margin-top: 5px; 
    border-collapse: collapse; }
    .question-table th, .question-table td { 
    border: 1px solid #008080; 
    padding: 5px; 
    font-size: 13px; }
    .question-table th {
     background: #008b8b; 
    color: #fff; }
    
    .questionPager a { 
    margin: 0 3px; 
    text-decoration: none; 
    color: #00b894; 
    font-weight: bold; 
    font-size: 12px; 
    }
    .questionPager span { 
    margin: 0 3px; 
    font-size: 12px;
    color: #ffd700;
    font-weight: bold;
     }
</style>
</head>
<body>
<%
    // --- Quiz Pagination Setup ---
    int currentPage = 1; // default currentPage
    int recordsPerPage = 5; // quizzes per page
    int questionsPerPage = 3; // questions per quiz per inner page

    if(request.getParameter("currentPage") != null) {
        currentPage = Integer.parseInt(request.getParameter("currentPage"));
    }

    int offset = (currentPage - 1) * recordsPerPage;

    QuizDAO dao = new QuizDAO();
    int totalRecords = dao.getTotalQuizCount();
    int totalPages = (int)Math.ceil(totalRecords * 1.0 / recordsPerPage);

    List<Quiz> quizzes = dao.getQuizzesWithQuestions(offset, recordsPerPage);

    int prevPage = currentPage - 1;
    int nextPage = currentPage + 1;
%>
<h2>All Quizzes</h2>

<table>
    <thead>
        <tr>
            <th>Sno</th>
            <th>Quiz Name</th>
            <th>Category</th>
            <th>Questions</th>
        </tr>
    </thead>
    <tbody>
    <%
        int count = offset + 1;
        for(Quiz quiz : quizzes) {
            List<Question> allQuestions = quiz.getQuestions();
            int totalQuestions = allQuestions.size();

            // --- Determine inner question page for this quiz ---
            int questionPage = 1;
            String param = request.getParameter("qPage_" + quiz.getId());
            if(param != null) {
                questionPage = Integer.parseInt(param);
            }
            int questionOffset = (questionPage - 1) * questionsPerPage;
            int questionEnd = Math.min(questionOffset + questionsPerPage, totalQuestions);
    %>
        <tr>
            <td><%= count++ %></td>
            <td><%= quiz.getQuizName() %></td>
            <td><%= quiz.getCategory() %></td>
            <td>
                <table class="question-table">
                    <tr>
                        <th>Qno</th>
                        <th>Question</th>
                        <th>A</th>
                        <th>B</th>
                        <th>C</th>
                        <th>D</th>
                        <th>Correct</th>
                    </tr>
                    <%
                        int qCount = questionOffset + 1;
                        for(int i = questionOffset; i < questionEnd; i++) {
                            Question q = allQuestions.get(i);
                    %>
                        <tr>
                            <td><%= qCount++ %></td>
                            <td><%= q.getQuestionText() %></td>
                            <td><%= q.getOptionA() %></td>
                            <td><%= q.getOptionB() %></td>
                            <td><%= q.getOptionC() %></td>
                            <td><%= q.getOptionD() %></td>
                            <td><%= q.getCorrectOption() %></td>
                        </tr>
                    <%
                        }
                    %>
                </table>

                <%-- Inner pager for questions --%>
                <div class="questionPager">
                    <%
                        int totalQuestionPages = (int)Math.ceil((double)totalQuestions / questionsPerPage);
                        for(int qp = 1; qp <= totalQuestionPages; qp++) {
                            if(qp == questionPage) {
                    %>
                        <span style="font-weight:bold; color:#66CDAA;"><%=qp%></span>
                    <%
                            } else {
                    %>
                        <a href="QuizList.jsp?currentPage=<%=currentPage%>&qPage_<%=quiz.getId()%>=<%=qp%>"><%=qp%></a>
                    <%
                            }
                        }
                    %>
                </div>
            </td>
        </tr>
    <%
        }
    %>
    </tbody>
</table>

<%-- Outer pager for quizzes --%>
<div class="pager">
    <% if(prevPage >= 1) { %>
        <a href="QuizList.jsp?currentPage=<%=prevPage%>">« Previous</a>
    <% } else { %>
        <span style="color: #b2bec3;">« Previous</span>
    <% } %>

    <%
        for(int i = 1; i <= totalPages; i++) {
            if(i == currentPage) {
    %>
        <span style="font-weight:bold; color:#20B2AA;"><%=i%></span>
    <%
            } else {
    %>
        <a href="QuizList.jsp?currentPage=<%=i%>"><%=i%></a>
    <%
            }
        }
    %>

    <% if(nextPage <= totalPages) { %>
        <a href="QuizList.jsp?currentPage=<%=nextPage%>">Next »</a>
    <% } else { %>
        <span style="font-weight:bold; color:#5F9EA0;">Next »</span>
    <% } %>
</div>

</body>
</html>
