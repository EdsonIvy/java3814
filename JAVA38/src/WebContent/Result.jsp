<!DOCTYPE html>
<html>
<head>
    <title>Quiz Result</title>
</head>
<body>

<h2>Quiz Result</h2>

<%
    int total = Integer.parseInt(request.getParameter("total"));
    int score = 0;

    for (int i = 0; i < total; i++) {
        int num1 = Integer.parseInt(request.getParameter("num1" + i));
        int num2 = Integer.parseInt(request.getParameter("num2" + i));
        int correctAnswer = num1 - num2;

        int userAnswer = 0;
        try {
            userAnswer = Integer.parseInt(request.getParameter("answer" + i));
        } catch (NumberFormatException e) {
            // Treat blank or invalid input as wrong
        }

        if (userAnswer == correctAnswer) {
            score++;
        }
%>
    <%= num1 %> - <%= num2 %> = <%= correctAnswer %>
    (Your answer: <%= userAnswer %>)<br>
<%
    }
%>

<br>
<b>Total Correct:</b> <%= score %> out of <%= total %>

</body>
</html>