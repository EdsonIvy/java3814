<%@ page contentType="text/html;charset=UTF-8" %>
<%@ page import="java.util.*" %>

<%
    // Number of questions
    final int TOTAL_QUESTIONS = 10;

    // Check whether the quiz is being submitted
    boolean submitted = request.getParameter("submit") != null;

    // Arrays to hold numbers
    int[] a = new int[TOTAL_QUESTIONS];
    int[] b = new int[TOTAL_QUESTIONS];

    // If first visit or refresh → generate new quiz
    if (!submitted) {
        Random rand = new Random();
        for (int i = 0; i < TOTAL_QUESTIONS; i++) {
            a[i] = rand.nextInt(50);
            b[i] = rand.nextInt(50);
        }
        session.setAttribute("a", a);
        session.setAttribute("b", b);
    } else {
        a = (int[]) session.getAttribute("a");
        b = (int[]) session.getAttribute("b");
    }
%>

<html>
<head>
    <title>Addition Quiz</title>
</head>
<body>

<h3>Addition Quiz</h3>

<% if (!submitted) { %>

<form method="post">
    <%
        for (int i = 0; i < TOTAL_QUESTIONS; i++) {
    %>
        <%= a[i] %> + <%= b[i] %> =
        <input type="text" name="answer<%= i %>" size="3" /><br />
    <%
        }
    %>
    <br />
    <input type="submit" name="submit" value="Submit" />
</form>

<p>Click the browser’s Refresh button to get a new quiz.</p>

<% } else { %>

<h3>Quiz Results</h3>

<%
    int correctCount = 0;

    for (int i = 0; i < TOTAL_QUESTIONS; i++) {
        int userAnswer = 0;
        try {
            userAnswer = Integer.parseInt(request.getParameter("answer" + i));
        } catch (Exception e) {
            userAnswer = Integer.MIN_VALUE;
        }

        int correctAnswer = a[i] + b[i];

        if (userAnswer == correctAnswer) {
            correctCount++;
%>
            <%= a[i] %> + <%= b[i] %> = <%= userAnswer %> Correct<br />
<%
        } else {
%>
            <%= a[i] %> + <%= b[i] %> = <%= userAnswer %> Wrong<br />
<%
        }
    }
%>

<br />
<b>The total correct count is <%= correctCount %></b>

<% } %>

</body>
</html>