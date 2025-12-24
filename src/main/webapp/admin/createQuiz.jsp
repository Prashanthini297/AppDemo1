<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<%@ page import="java.util.List, com.quiz.dao.QuizDAO" %>
<%
    QuizDAO dao = new QuizDAO();
    List<String> categories = dao.getAllCategories();
%>
    
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>Insert title here</title>
</head>
<style>
    body {
        font-family: Arial, sans-serif;
        background: linear-gradient(135deg,#E6F4F3, #D2ECEA);
        height: 100vh;
        display: flex;
        justify-content: center;
        align-items: center;
    }
    .container {
        background-color: white;
        padding: 30px 40px;
        border-radius: 12px;
        box-shadow: 0 4px 10px rgba(0,0,0,0.12);
        width: 350px;
        text-align: center;
    }
    h2 {
        color: ##006D6F;
        margin-bottom: 20px;
    }
    label {
        display: block;
        margin-top: 10px;
        font-weight: bold;
        text-align: left;
        color: #2d3436;
    }
    input[type="text"] {
        width: 100%;
        padding: 8px;
        margin-top: 5px;
        border: 1px solid #b2bec3;
        border-radius: 6px;
        font-size: 14px;
         box-sizing: border-box;
    }
    button {
        margin-top: 20px;
        width: 100%;
        padding: 10px;
        background-color: #006D6F;
        color: white;
        border: none;
        border-radius: 6px;
        font-size: 16px;
        cursor: pointer;
        box-shadow: 0 6px 15px rgba(0,109,111,0.18);
    }
    button:hover {
        background-color: #004F52;
    }
    select {
	    width: 100%;
	    padding: 8px;
	    margin-top: 5px;
	    border: 1px solid #b2bec3;
	    border-radius: 6px;
	    font-size: 14px;
	    background-color: white;
	    -webkit-appearance: none; /* remove default dropdown arrow style for WebKit browsers */
	    -moz-appearance: none;    /* remove default dropdown arrow style for Firefox */
	    appearance: none;
	}
    
   
</style>

<body>
    <div class="container">
    
        <h2>Create New Quiz</h2>
         <% String error = request.getParameter("error");
           String success = request.getParameter("success");
           if (error != null) { %>
            <div class="msg error"><%= error %></div>
        <% } else if (success != null) { %>
            <div class="msg success"><%= success %></div>
        <% } %>
        
        <form action="../CreateQuizServlet" method="post">
        
            <label for="title">Quiz Title</label>
            <input type="text" id="title" name="title" placeholder="Enter quiz title" required>
            
			<label for="category">Category</label>
			<select id="category" name="category" required>
			    <option value="" disabled selected>--- Select Category ---</option>
			    <%
			        for(String cat : categories) {
			    %>
			        <option value="<%=cat%>"><%=cat%></option>
			    <%
			        }
			    %>
			</select>

            <button type="submit">Create Quiz</button>
        </form>
    </div>
</body>
</html>