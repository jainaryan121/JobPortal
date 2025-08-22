<%@ page language="java" contentType="text/html; charset=UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Job Portal</title>
    <style>
        body {
            font-family: Arial, sans-serif;
            background: linear-gradient(135deg, #1cc88a, #4e73df);
            margin: 0;
            padding: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
        }
        .register-container {
            background: #fff;
            padding: 30px;
            border-radius: 12px;
            box-shadow: 0px 8px 16px rgba(0,0,0,0.25);
            width: 400px;
            text-align: center;
        }
        .register-container h2 {
            margin-bottom: 20px;
            color: #333;
        }
        .register-container input[type="text"],
        .register-container input[type="email"],
        .register-container input[type="password"],
        .register-container select {
            width: 90%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ddd;
            border-radius: 8px;
            font-size: 14px;
        }
        .register-container input[type="submit"] {
            width: 95%;
            padding: 10px;
            background: #1cc88a;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 16px;
            transition: 0.3s;
        }
        .register-container input[type="submit"]:hover {
            background: #4e73df;
        }
        .register-container p {
            margin-top: 15px;
            font-size: 14px;
        }
        .register-container a {
            color: #1cc88a;
            text-decoration: none;
            font-weight: bold;
        }
        .register-container a:hover {
            text-decoration: underline;
        }
    </style>
</head>
<body>
    <div class="register-container">
        <h2>Create Account</h2>
        <form action="RegisterServlet" method="post">
            <input type="text" name="name" placeholder="Enter your name" required /><br>
            <input type="email" name="email" placeholder="Enter your email" required /><br>
            <input type="password" name="password" placeholder="Enter your password" required /><br>
            <select name="role" required>
                <option value="" disabled selected>Select your role</option>
                <option value="jobseeker">Job Seeker</option>
                <option value="recruiter">Recruiter</option>
            </select><br>
            <input type="submit" value="Register" />
        </form>
        <p>Already have an account? <a href="login.jsp">Login here</a></p>
    </div>
</body>
</html>
