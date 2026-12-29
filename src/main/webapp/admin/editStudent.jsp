<%@ page contentType="text/html;charset=UTF-8" language="java"
	isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>

<!DOCTYPE html>
<html>
<head>
<title></title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">
<!-- 引入bootstrap -->
<link rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/admin/css/bootstrap.min.css">
<!-- 引入JQuery  bootstrap.js-->
<script
	src="${pageContext.request.contextPath}/admin/js/jquery-3.2.1.min.js"></script>
<script
	src="${pageContext.request.contextPath}/admin/js/bootstrap.min.js"></script>
</head>
<body>
	<!-- 顶栏 -->
	<jsp:include page="top.jsp"></jsp:include>
	<!-- 中间主体 -->
	<div class="container" id="content">
		<div class="row">
			<jsp:include page="menu.jsp"></jsp:include>
			<div class="col-md-10">
				<div class="panel panel-default">
					<div class="panel-heading">
						<div class="row">
							<h1 style="text-align: center;">修改学生信息</h1>
						</div>
					</div>
					<div class="panel-body">

						<form class="form-horizontal" role="form"
							action="${pageContext.request.contextPath}/admin/editStudentCommit"
							id="editForm" method="post">
							<div class="form-group"   >
								<label for="inputEmail3" class="col-sm-2 control-label">学生编号</label>
								<div class="col-sm-10">
									<input readonly="readonly" type="text" class="form-control" name="sid"
										  value="${student.studentId}" 
										placeholder="请输入学生编码">
								</div>
							</div>
							<div class="form-group" >
								<label for="inputEmail3" class="col-sm-2 control-label">用户编号</label>
								<div class="col-sm-10">
									<input readonly="readonly" type="text" class="form-control"
										  value="${student.userId}" name="userId"
										placeholder="请输入学生编码">
								</div>
							</div>
							<div class="form-group">
								<label for="inputEmail3" class="col-sm-2 control-label">学生编号</label>
								<div class="col-sm-10">
									<input readonly="readonly" type="text" class="form-control"
										  value="${student.user.userAccount}" name="userAccount"
										placeholder="请输入学生编码">
								</div>
							</div>
							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">学生名称</label>
								<div class="col-sm-10">
									<input type="text" class="form-control" id="userName"
										name="userName" value="${student.user.userName}"
										placeholder="请输入学生名称">
								</div>
							</div>

							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">学生联系方式</label>
								<div class="col-sm-10">
									<input type="text" class="form-control" name="userTel"
										value="${student.user.userTel}" placeholder="学生联系方式">
								</div>
							</div>
							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">学生性别</label>
								<div class="col-sm-10">
									
									<label><input name="userGender" type="radio" value="1" <c:if test="${student.user.userGender eq 1}">checked</c:if>/>男
									</label> <label><input name="userGender" type="radio" value="0" <c:if test="${student.user.userGender eq 0}">checked</c:if>/>女
									</label>  
								</div>
							</div>

							<div class="form-group" style="text-align: center">
								<button class="btn btn-default" type="submit">提交</button>
								<button class="btn btn-default" type="reset">重置</button>
							</div>
						</form>
					</div>

				</div>

			</div>
		</div>
	</div>
	<div class="container" id="footer">
		<div class="row">
			<div class="col-md-12"></div>
		</div>
	</div>
</body>

</html>