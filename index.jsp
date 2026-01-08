<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c" %>
<!DOCTYPE html>
<html>
<head>
    <title>Student Management System</title>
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
            padding: 20px;
        }
        
        .container {
            max-width: 1200px;
            margin: 0 auto;
            background: white;
            border-radius: 20px;
            box-shadow: 0 20px 60px rgba(0,0,0,0.3);
            overflow: hidden;
        }
        
        .header {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
            padding: 30px;
            text-align: center;
        }
        
        .header h1 {
            font-size: 2.5em;
            margin-bottom: 10px;
            font-weight: 300;
        }
        
        .header h1 i {
            margin-right: 15px;
        }
        
        .controls {
            padding: 25px;
            background: #f8f9fa;
            border-bottom: 1px solid #dee2e6;
            display: flex;
            justify-content: space-between;
            align-items: center;
            flex-wrap: wrap;
            gap: 15px;
        }
        
        .btn {
            padding: 12px 24px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-weight: 600;
            font-size: 14px;
            text-decoration: none;
            display: inline-flex;
            align-items: center;
            gap: 8px;
            transition: all 0.3s ease;
        }
        
        .btn-primary {
            background: #667eea;
            color: white;
        }
        
        .btn-primary:hover {
            background: #5a67d8;
            transform: translateY(-2px);
            box-shadow: 0 5px 15px rgba(102, 126, 234, 0.4);
        }
        
        .btn-success {
            background: #48bb78;
            color: white;
        }
        
        .btn-success:hover {
            background: #38a169;
            transform: translateY(-2px);
        }
        
        .btn-warning {
            background: #ed8936;
            color: white;
        }
        
        .btn-warning:hover {
            background: #dd6b20;
            transform: translateY(-2px);
        }
        
        .btn-danger {
            background: #f56565;
            color: white;
        }
        
        .btn-danger:hover {
            background: #e53e3e;
            transform: translateY(-2px);
        }
        
        .search-box {
            flex: 1;
            max-width: 400px;
            position: relative;
        }
        
        .search-box input {
            width: 100%;
            padding: 12px 20px 12px 45px;
            border: 2px solid #e2e8f0;
            border-radius: 8px;
            font-size: 14px;
            transition: all 0.3s;
        }
        
        .search-box input:focus {
            outline: none;
            border-color: #667eea;
            box-shadow: 0 0 0 3px rgba(102, 126, 234, 0.2);
        }
        
        .search-icon {
            position: absolute;
            left: 15px;
            top: 50%;
            transform: translateY(-50%);
            color: #a0aec0;
        }
        
        .content {
            padding: 30px;
        }
        
        .table-container {
            overflow-x: auto;
            border-radius: 10px;
            box-shadow: 0 5px 15px rgba(0,0,0,0.08);
        }
        
        table {
            width: 100%;
            border-collapse: collapse;
            min-width: 800px;
        }
        
        thead {
            background: linear-gradient(135deg, #667eea 0%, #764ba2 100%);
            color: white;
        }
        
        th {
            padding: 18px 20px;
            text-align: left;
            font-weight: 600;
            font-size: 14px;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }
        
        tbody tr {
            border-bottom: 1px solid #e2e8f0;
            transition: all 0.3s;
        }
        
        tbody tr:hover {
            background: #f7fafc;
            transform: translateX(5px);
        }
        
        td {
            padding: 18px 20px;
            color: #4a5568;
        }
        
        .empty-state {
            text-align: center;
            padding: 60px 20px;
            color: #a0aec0;
        }
        
        .empty-state i {
            font-size: 4em;
            margin-bottom: 20px;
            opacity: 0.5;
        }
        
        .empty-state h3 {
            font-size: 1.5em;
            margin-bottom: 10px;
            color: #718096;
        }
        
        .message {
            padding: 15px 25px;
            margin: 20px;
            border-radius: 10px;
            display: flex;
            align-items: center;
            gap: 15px;
        }
        
        .message-info {
            background: #ebf8ff;
            border: 1px solid #bee3f8;
            color: #2c5282;
        }
        
        .action-buttons {
            display: flex;
            gap: 8px;
        }
        
        .btn-small {
            padding: 8px 16px;
            font-size: 12px;
        }
        
        .course-badge {
            display: inline-block;
            padding: 4px 12px;
            border-radius: 20px;
            font-size: 12px;
            font-weight: 600;
            background: #e6f7ff;
            color: #1890ff;
        }
        
        @media (max-width: 768px) {
            .controls {
                flex-direction: column;
                align-items: stretch;
            }
            
            .search-box {
                max-width: 100%;
            }
            
            .btn-group {
                display: flex;
                flex-direction: column;
                gap: 10px;
            }
        }
    </style>
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.0.0/css/all.min.css">
</head>
<body>
    <div class="container">
        <div class="header">
            <h1><i class="fas fa-graduation-cap"></i> Student Management System</h1>
            <p>Manage student records efficiently</p>
        </div>
        
        <div class="controls">
            <div class="btn-group">
                <a href="StudentServlet?action=new" class="btn btn-primary">
                    <i class="fas fa-plus"></i> Add New Student
                </a>
                <a href="StudentServlet" class="btn btn-success">
                    <i class="fas fa-sync-alt"></i> Refresh List
                </a>
                <c:choose>
                    <c:when test="${not empty showDeleted && showDeleted}">
                        <a href="StudentServlet" class="btn btn-warning">
                            <i class="fas fa-users"></i> View Active Students
                        </a>
                    </c:when>
                    <c:otherwise>
                        <a href="StudentServlet?action=deleted" class="btn btn-warning">
                            <i class="fas fa-trash-restore"></i> View Deleted Students
                        </a>
                    </c:otherwise>
                </c:choose>
            </div>
            
            <div class="search-box">
                <i class="fas fa-search search-icon"></i>
                <form action="StudentServlet" method="get" style="display: inline;">
                    <input type="hidden" name="action" value="search">
                    <input type="text" name="keyword" placeholder="Search students..." value="${searchKeyword}">
                </form>
            </div>
        </div>
        
        <c:if test="${not empty showDeleted && showDeleted}">
            <div class="message message-info">
                <i class="fas fa-info-circle"></i>
                <div>
                    <strong>Viewing deleted students</strong>
                    <p>Click "Restore" to recover a student back to active list.</p>
                </div>
            </div>
        </c:if>
        
        <div class="content">
            <h2 style="margin-bottom: 20px; color: #2d3748;">
                <i class="fas fa-list"></i> Student Records
                <c:if test="${not empty students}">
                    <span style="font-size: 14px; color: #718096; margin-left: 10px;">
                        (${students.size()} records)
                    </span>
                </c:if>
            </h2>
            
            <c:choose>
                <c:when test="${not empty students && not empty students[0]}">
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Course</th>
                                    <th>Email</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="student" items="${students}">
                                    <tr>
                                        <td><strong>#${student.id}</strong></td>
                                        <td>
                                            <div style="font-weight: 600;">${student.name}</div>
                                        </td>
                                        <td>
                                            <span class="course-badge">${student.course}</span>
                                        </td>
                                        <td>
                                            <a href="mailto:${student.email}" style="color: #667eea; text-decoration: none;">
                                                <i class="fas fa-envelope"></i> ${student.email}
                                            </a>
                                        </td>
                                        <td>
                                            <div class="action-buttons">
                                                <c:choose>
                                                    <c:when test="${not empty showDeleted && showDeleted}">
                                                        <a href="StudentServlet?action=restore&id=${student.id}" 
                                                           onclick="return confirm('Restore this student?')"
                                                           class="btn btn-success btn-small">
                                                            <i class="fas fa-undo"></i> Restore
                                                        </a>
                                                    </c:when>
                                                    <c:otherwise>
                                                        <a href="StudentServlet?action=edit&id=${student.id}" 
                                                           class="btn btn-primary btn-small">
                                                            <i class="fas fa-edit"></i> Edit
                                                        </a>
                                                        <a href="StudentServlet?action=delete&id=${student.id}" 
                                                           onclick="return confirm('Are you sure you want to delete this student?')"
                                                           class="btn btn-danger btn-small">
                                                            <i class="fas fa-trash"></i> Delete
                                                        </a>
                                                    </c:otherwise>
                                                </c:choose>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                
                <c:when test="${not empty deletedStudents && not empty deletedStudents[0]}">
                    <div class="table-container">
                        <table>
                            <thead>
                                <tr>
                                    <th>ID</th>
                                    <th>Name</th>
                                    <th>Course</th>
                                    <th>Email</th>
                                    <th>Actions</th>
                                </tr>
                            </thead>
                            <tbody>
                                <c:forEach var="student" items="${deletedStudents}">
                                    <tr>
                                        <td><strong>#${student.id}</strong></td>
                                        <td>${student.name}</td>
                                        <td><span class="course-badge">${student.course}</span></td>
                                        <td>${student.email}</td>
                                        <td>
                                            <div class="action-buttons">
                                                <a href="StudentServlet?action=restore&id=${student.id}" 
                                                   onclick="return confirm('Restore this student?')"
                                                   class="btn btn-success btn-small">
                                                    <i class="fas fa-undo"></i> Restore
                                                </a>
                                            </div>
                                        </td>
                                    </tr>
                                </c:forEach>
                            </tbody>
                        </table>
                    </div>
                </c:when>
                
                <c:otherwise>
                    <div class="empty-state">
                        <i class="fas fa-user-graduate"></i>
                        <h3>No student records found</h3>
                        <p>
                            <c:choose>
                                <c:when test="${not empty showDeleted && showDeleted}">
                                    No students have been deleted yet.
                                </c:when>
                                <c:otherwise>
                                    Start by adding your first student!
                                </c:otherwise>
                            </c:choose>
                        </p>
                        <c:if test="${empty showDeleted || !showDeleted}">
                            <a href="StudentServlet?action=new" class="btn btn-primary" style="margin-top: 20px;">
                                <i class="fas fa-plus"></i> Add First Student
                            </a>
                        </c:if>
                    </div>
                </c:otherwise>
            </c:choose>
        </div>
    </div>
    
    <script>
        // Auto submit search on Enter
        document.querySelector('input[name="keyword"]').addEventListener('keypress', function(e) {
            if (e.key === 'Enter') {
                this.form.submit();
            }
        });
        
        // Focus search input
        document.querySelector('input[name="keyword"]').focus();
    </script>
</body>
</html>