<%@ page contentType="text/html;charset=UTF-8" language="java" isELIgnored="false" %>

<div class="col-md-2">
    <ul class="nav nav-pills nav-stacked" id="nav">
        <li><a href="${pageContext.request.contextPath}/admin/showStudent">学生信息管理<span class="glyphicon glyphicon-pencil pull-right"/></a></li>
        <li><a href="${pageContext.request.contextPath}/admin/showTeacher">教师信息管理<span class="glyphicon glyphicon-pencil pull-right" /></a></li>
         <li><a href="javascript:login()">退出<span class="glyphicon glyphicon-pencil pull-right" /></a></li>
         

         
        <%--<li class="disabled"><a href="##">Responsive</a></li>--%>
    </ul>
    <script>
    function login(){
    	window.location.href="../login.html"
    }
    </script>
</div>