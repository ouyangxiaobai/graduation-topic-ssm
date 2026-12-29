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
							<h1 style="text-align: center;">修改教师信息</h1>
						</div>
					</div>
					<div class="panel-body">

						<form class="form-horizontal" role="form"
							action="${pageContext.request.contextPath}/admin/editTeacherCommit"
							id="editForm" method="post">
							<div class="form-group">
								<label for="inputEmail3" class="col-sm-2 control-label">教师编号</label>
								<div class="col-sm-10">
									<input readonly="readonly" type="text" class="form-control"
										name="sid" value="${teacher.teacherId}" placeholder="请输入教师编码">
								</div>
							</div>
							<div class="form-group">
								<label for="inputEmail3" class="col-sm-2 control-label">用户编号</label>
								<div class="col-sm-10">
									<input readonly="readonly" type="text" class="form-control"
										value="${teacher.userId}" name="userId" placeholder="请输入教师编码">
								</div>
							</div>
							<div class="form-group">
								<label for="inputEmail3" class="col-sm-2 control-label">教师编号</label>
								<div class="col-sm-10">
									<input readonly="readonly" type="text" class="form-control"
										value="${teacher.user.userAccount}" name="userAccount"
										placeholder="请输入教师编码">
								</div>
							</div>
							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">教师名称</label>
								<div class="col-sm-10">
									<input type="text" class="form-control" id="userName"
										name="userName" value="${teacher.user.userName}"
										placeholder="请输入教师名称">
								</div>
							</div>

							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">教师联系方式</label>
								<div class="col-sm-10">
									<input type="text" class="form-control" name="userTel"
										value="${teacher.user.userTel}" placeholder="教师联系方式">
								</div>
							</div>
							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">教师性别</label>
								<div class="col-sm-10">

									<label><input name="userGender" type="radio" value="1"
										<c:if test="${teacher.user.userGender eq 1}">checked</c:if> />男
									</label> <label><input name="userGender" type="radio" value="0"
										<c:if test="${teacher.user.userGender eq 0}">checked</c:if> />女
									</label>
								</div>
							</div>
							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">教师研究方向</label>
								<div class="col-sm-10">
									<input type="text" class="form-control" name="desc"
										value="${teacher.teacherDescribe}" placeholder="教师研究方向">
								</div>
							</div>
							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">职称</label>
								<div class="col-sm-10">
									<input type="text" class="form-control" name="zhic"
										value="${teacher.zhicheng}" placeholder="职称">
								</div>
							</div>
							<div class="form-group">
								<label for="inputPassword3" class="col-sm-2 control-label">所属实验室 </label>
								<div class="col-sm-10">
									<select name="shiyanshi">
									
										<c:forEach var="temp" items="${ depts }">
 										 <option value="${temp.deptId}" <c:if test="${temp.deptId eq teacher.deptId}">selected</c:if>>${temp.deptName}</option> 

										</c:forEach>

									</select>  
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