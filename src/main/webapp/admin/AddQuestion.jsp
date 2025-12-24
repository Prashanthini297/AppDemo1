<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>

<head>
  
<style>
  body {
    font-family: 'Segoe UI', sans-serif;
    background-color: #f4fbfb;
    margin: 0;
    padding: 0;
  }
   .cyan-select:focus {
  border-color: #006d6f;
  box-shadow: 0 0 0 2px rgba(0,109,111,.4);
}
.cyan-select option:checked {
  background-color: #006d6f !important;
  color: #ffffff !important;
}
.cyan-select:hover {
  border-color: #006d6f;
  background-color: #f0fbfb;
  cursor: pointer;
}

  /* Header */
  header {
    position: fixed;
    top: 0;
    left: 0;
    width: 100%;
    height: 55px;
    background-color: #006d6f;
    color: white;
    display: flex;
    align-items: center;
    padding: 15px 20px;
    box-shadow: 0 2px 4px rgba(0, 0, 0, 0.15);
    z-index: 1001;
  }

  header h2 {
    margin: 0;
    font-size: 18px;
  }

  .burger {
    width: 25px;
    height: 20px;
    cursor: pointer;
    display: flex;
    flex-direction: column;
    justify-content: space-between;
    margin-right: 15px;
  }

  .burger div {
    height: 3px;
    background-color: white;
    border-radius: 2px;
  }

  /* Sidebar */
  nav.sidebar {
    position: fixed;
    top: 55px;
    left: -220px;
    width: 220px;
    height: calc(100vh - 55px);
    background-color: #343a40;
    padding-top: 20px;
    transition: left 0.3s ease;
    z-index: 1000;
  }

  nav.sidebar.open {
    left: 0;
  }

  nav.sidebar button {
    background: none;
    border: none;
    color: white;
    padding: 12px 20px;
    text-align: left;
    font-size: 15px;
    width: 100%;
    cursor: pointer;
  }

  nav.sidebar button:hover {
    background-color: #006d6f;
  }

  /* Main Content */
  main.content {
    padding: 75px 15px 20px;
    max-width: 500px;
    margin: auto;
  }

  form {
    background-color: #ffffff;
    padding: 22px;
    border-radius: 8px;
    box-shadow: 0 0 6px rgba(0,0,0,0.12);
  }

  label {
    font-weight: 600;
    margin-top: 12px;
    display: block;
    color: #004f52;
  }

  input[type="text"],
  textarea,
  select {
    width: 100%;
    padding: 9px;
    margin-top: 5px;
    border: 1px solid #b2dfdb;
    border-radius: 4px;
    font-size: 14px;
  }

  input[type="submit"] {
    background-color: #006d6f;
    color: white;
    border: none;
    padding: 10px 16px;
    margin-top: 20px;
    cursor: pointer;
    border-radius: 5px;
    font-size: 15px;
    width: 100%;
  }

  input[type="submit"]:hover {
    background-color: #004f52;
  }

  a.back-link {
    display: block;
    text-align: center;
    margin-top: 15px;
    color: #006d6f;
    text-decoration: none;
    font-weight: 600;
  }

  a.back-link:hover {
    text-decoration: underline;
  }

  p.message {
    text-align: center;
    font-weight: 600;
    margin-bottom: 15px;
  }

  p.message.success {
    color: #006400;
  }

  p.message.error {
    color: #b00020;
  }

  @media (max-width: 600px) {
    main.content {
      padding: 80px 10px 20px;
    }

    form {
      padding: 15px;
    }
   
    

   
  }
</style>


  <title>Add New Question</title>
</head>

<body>

  <header>
    <div class="burger" id="burger">
      <div></div>
      <div></div>
      <div></div>
    </div>
    <h2>Add New Question</h2>
  </header>

  <nav class="sidebar" id="sidebar">
    <button onclick="window.location.href='AdminDashboard.jsp'">Dashboard</button>
    <button onclick="window.location.href='AdminLogin.jsp'">Logout</button>
    <button onclick="window.location.href='/OnlineQuiz/QuestionListServlet'">list</button>
  </nav>

  <main class="content">
    <% 
      String success = request.getParameter("success");
      String error = request.getParameter("error");
      if (success != null) { 
    %>
      <p class="message success"><%= success %></p>
    <% } else if (error != null) { %>
      <p class="message error"><%= error %></p>
    <% } %>

    <form action="/OnlineQuiz/AddQuestionServlet" method="post">
		<label>Category:</label><br /> 
		<select name="category" class="cyan-select" required>
		    <option value="">-- Select Category --</option>
		    <option value="Java">Java</option>
		    <option value="SQL">SQL</option>
		    <option value="HTML">HTML</option>
		    <option value="Python">Python</option>
		    <option value="General">General</option>
  		</select><br /> <br /> 
		<label>Question Text:</label><br/>
      <textarea name="questionText" rows="3" cols="50" required></textarea><br/><br/>

      <label>Option A:</label><br/>
      <input type="text" name="optionA" required/><br/><br/>

      <label>Option B:</label><br/>
      <input type="text" name="optionB" required/><br/><br/>

      <label>Option C:</label><br/>
      <input type="text" name="optionC" required/><br/><br/>

      <label>Option D:</label><br/>
      <input type="text" name="optionD" required/><br/><br/>

      <label>Correct Option:</label><br/>
      <select name="correctOption" class="cyan-select" required>
          <option value="">--Select Correct Option--</option>
          <option value="A">Option A</option>
          <option value="B">Option B</option>
          <option value="C">Option C</option>
          <option value="D">Option D</option>
      </select><br/><br/>

      <input type="submit" value="Add Question"/>
    </form>

    <a href="<%=request.getContextPath()%>/admin/AdminDashboard.jsp">Back to Dashboard</a>
  </main>

  <script>
    const burger = document.getElementById('burger');
    const sidebar = document.getElementById('sidebar');

    burger.addEventListener('click', () => {
      sidebar.classList.toggle('open');
    });
  </script>

</body>

</html>
