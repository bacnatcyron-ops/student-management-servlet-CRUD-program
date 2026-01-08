<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Delete Student</title>
    <style>
        body { font-family: Arial; margin: 20px; }
        h1 { color: #333; }
        .btn { 
            padding: 10px 15px; text-decoration: none; 
            border-radius: 4px; margin: 5px; display: inline-block;
            border: none; cursor: pointer;  
        }
        .btn-danger { background: #f44336; color: white; }
        .btn-cancel { background: #757575; color: white; }
        .warning-box { 
            border: 2px solid #f44336; padding: 20px; 
            margin: 20px 0; background: #ffebee;
        }
        table { margin: 20px 0; width: 100%; }
        td { padding: 10px; }
        .field-name { font-weight: bold; width: 100px; }
    </style>
</head>
<body>
    <h1>📚 Student Management</h1>
    <a href="students?action=list" class="btn btn-cancel">⬅ Back to List</a>
    
    <h2 style="color: #f44336;">⚠️ DELETE STUDENT</h2>
    
    <div class="warning-box">
        <h3>Are you sure you want to delete this student?</h3>
        <p>This action cannot be undone!</p>
        
        <table>
            <tr>
                <td class="field-name">Student ID:</td>
                <td>${student.studentId}</td>
            </tr>
            <tr>
                <td class="field-name">Name:</td>
                <td>${student.name}</td>
            </tr>
            <tr>
                <td class="field-name">Email:</td>
                <td>${student.email}</td>
            </tr>
            <tr>
                <td class="field-name">Course:</td>
                <td>${student.course}</td>
            </tr>
            <tr>
                <td class="field-name">GPA:</td>
                <td>${student.gpa}</td>
            </tr>
        </table>
        
        <br>
        <form action="students" method="post">
            <input type="hidden" name="action" value="delete">
            <input type="hidden" name="id" value="${student.id}">
            <input type="submit" value="🗑️ Delete Permanently" class="btn btn-danger">
            <a href="students?action=list" class="btn btn-cancel">❌ Cancel</a>
        </form>
    </div>
</body>
</html>