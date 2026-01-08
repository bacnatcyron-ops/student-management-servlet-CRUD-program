<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.student.model.Student" %>
<%
    Student student = (Student) request.getAttribute("student");
    if (student == null) {
        response.sendRedirect("StudentServlet");
        return;
    }
%>
<!DOCTYPE html>
<html>
<head>
    <title>Edit Student</title>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }
        
        body {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            min-height: 100vh;
            display: flex;
            justify-content: center;
            align-items: center;
            padding: 20px;
        }
        
        .form-container {
            width: 100%;
            max-width: 500px;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        
        .form-header {
            background: linear-gradient(135deg, #f39c12 0%, #e67e22 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .form-header h1 {
            font-size: 1.8em;
            font-weight: 300;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 15px;
        }
        
        .form-body {
            padding: 40px;
        }
        
        .form-group {
            margin-bottom: 25px;
        }
        
        label {
            display: block;
            margin-bottom: 8px;
            color: #4a5568;
            font-weight: 600;
            font-size: 14px;
        }
        
        input, select {
            width: 100%;
            padding: 14px 20px;
            border: 2px solid #e2e8f0;
            border-radius: 10px;
            font-size: 16px;
            transition: all 0.3s;
            background: white;
        }
        
        input:focus, select:focus {
            outline: none;
            border-color: #f39c12;
            box-shadow: 0 0 0 3px rgba(243, 156, 18, 0.2);
        }
        
        .button-group {
            display: flex;
            gap: 15px;
            margin-top: 30px;
        }
        
        .btn {
            flex: 1;
            padding: 15px;
            border: none;
            border-radius: 10px;
            font-size: 16px;
            font-weight: 600;
            cursor: pointer;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 10px;
            transition: all 0.3s;
        }
        
        .btn-warning {
            background: #f39c12;
            color: white;
        }
        
        .btn-warning:hover {
            background: #e67e22;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(243, 156, 18, 0.4);
        }
        
        .btn-secondary {
            background: #a0aec0;
            color: white;
        }
        
        .btn-secondary:hover {
            background: #718096;
            transform: translateY(-2px);
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div class="form-container">
        <div class="form-header">
            <h1><i class="fas fa-edit"></i> Edit Student</h1>
        </div>
        
        <div class="form-body">
            <form action="StudentServlet" method="post">
                <input type="hidden" name="action" value="update">
                <input type="hidden" name="id" value="<%= student.getId() %>">
                
                <div class="form-group">
                    <label for="name"><i class="fas fa-user"></i> Full Name</label>
                    <input type="text" id="name" name="name" 
                           value="<%= student.getName() %>" required>
                </div>
                
                <div class="form-group">
                    <label for="course"><i class="fas fa-graduation-cap"></i> Course</label>
                    <select id="course" name="course" required>
                        <option value="Bachelor of Science in Computer Engineering (BSCPE)" 
                            <%= student.getCourse().equals("Bachelor of Science in Computer Engineering (BSCPE)") ? "selected" : "" %>>
                            BSCPE - Computer Engineering
                        </option>
                        <option value="Bachelor of Science in Hospitality Management (BSHM)"
                            <%= student.getCourse().equals("Bachelor of Science in Hospitality Management (BSHM)") ? "selected" : "" %>>
                            BSHM - Hospitality Management
                        </option>
                        <option value="Bachelor of Science in Information Technology (BSIT)"
                            <%= student.getCourse().equals("Bachelor of Science in Information Technology (BSIT)") ? "selected" : "" %>>
                            BSIT - Information Technology
                        </option>
                        <option value="Bachelor of Science in Office Administration (BSOA)"
                            <%= student.getCourse().equals("Bachelor of Science in Office Administration (BSOA)") ? "selected" : "" %>>
                            BSOA - Office Administration
                        </option>
                    </select>
                </div>
                
                <div class="form-group">
                    <label for="email"><i class="fas fa-envelope"></i> Email Address</label>
                    <input type="email" id="email" name="email" 
                           value="<%= student.getEmail() %>" required>
                </div>
                
                <div class="button-group">
                    <button type="submit" class="btn btn-warning">
                        <i class="fas fa-save"></i> Update Student
                    </button>
                    <a href="StudentServlet" class="btn btn-secondary">
                        <i class="fas fa-times"></i> Cancel
                    </a>
                </div>
            </form>
        </div>
    </div>
    
    <script>
        // Focus on name field
        document.getElementById('name').focus();
    </script>
</body>
</html>