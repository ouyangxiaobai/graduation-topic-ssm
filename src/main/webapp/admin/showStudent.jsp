<%@ page contentType="text/html;charset=UTF-8" language="java"
	isELIgnored="false"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/core" prefix="c"%>
<%@ taglib uri="http://java.sun.com/jsp/jstl/fmt" prefix="fmt"%>

<!DOCTYPE html>
<html>
<head>
<title>学生信息显示</title>

<meta name="viewport" content="width=device-width, initial-scale=1.0">
<!-- 引入bootstrap -->
<link rel="stylesheet" type="text/css"
	href="${pageContext.request.contextPath}/admin/css/bootstrap.min.css">
<!-- 引入JQuery  bootstrap.js-->
<script
	src="${pageContext.request.contextPath}/admin/js/bootstrap.min.js"></script>
<script
	src="${pageContext.request.contextPath}/admin/js/jquery-3.2.1.min.js"></script>

<%--<meta http-equiv="Content-Type" content="text/html; charset=UTF-8">--%>
<style>
ul.pagination {
	display: inline-block;
	padding: 0;
	margin: 0;
}

ul.pagination li {
	display: inline;
}

ul.pagination li a {
	color: black;
	float: left;
	padding: 8px 16px;
	text-decoration: none;
	transition: background-color .3s;
	border: 1px solid #ddd;
}

ul.pagination li a.active {
	background-color: #4CAF50;
	color: white;
	border: 1px solid #4CAF50;
}
ul










.pagination





 





li





 





a










:hover










:not





 





(
.active





 





)
{
background-color










:





 





#ddd










;
}
</style>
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
							<h1 class="col-md-5">学生信息管理</h1>
						 
							<button class="btn btn-default col-md-2" style="margin-top: 20px"
								onClick="location.href='${pageContext.request.contextPath}/admin/addStudent.jsp'">
								添加学生信息
								<sapn class="glyphicon glyphicon-plus" />
							</button>

						</div>
					</div>
					<table class="table table-bordered">
						<thead>
							<tr>
								<th>学生编号</th>
								<th>学生账号</th>
								<th>学生姓名</th>
								<th>学生电话</th>
								<th>学生性别</th>
								<th>操作</th>
							</tr>
						</thead>
						<tbody>
							<c:forEach items="${students}" var="item">
								<tr>
									<td>${item.studentId}</td>
									<td>${item.user.userAccount}</td>
									<td>${item.user.userName}</td>
									<td>${item.user.userTel}</td>
									<td>${item.user.sex}</td>


									<td>
										<button class="btn btn-default btn-xs btn-info"
											onClick="location.href='${pageContext.request.contextPath}/admin/editStudent?id=${item.studentId}'">修改</button>
										<button class="btn btn-default btn-xs btn-danger btn-primary"
											onclick="removeStudent('${item.studentId}')">删除</button> <%--<button class="btn btn-default btn-xs btn-danger btn-primary" onClick="location.href='${pageContext.request.contextPath}/admin/removeUser?id=${item.studentId}'">删除</button>--%>
										<!--弹出框-->
									</td>
								</tr>
							</c:forEach>
						</tbody>
					</table>
					<div class="panel-footer">
						<ul class="pagination">
							<li><a
								href="${pageContext.request.contextPath}/admin/showStudent?page=${nowpage - 1}">«</a></li>
							<c:forEach var="i" begin="1" end="${ pagesize }">
								<c:if test="${nowpage eq i}">
									<li><a class="active"
										href="${pageContext.request.contextPath}/admin/showStudent?page=${nowpage}">${i}</a></li>
								</c:if>
								<c:if test="${nowpage ne i}">
									<li><a
										href="${pageContext.request.contextPath}/admin/showStudent?page=${i}">${i}</a></li>
								</c:if>
							</c:forEach>
							<li><a
								href="${pageContext.request.contextPath}/admin/showStudent?page=${nowpage + 1}">«</a></li>
						</ul>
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
<script type="text/javascript">
		<%--设置菜单中选中背景色改变,nth-child(1)中参数1表示第1个导航栏，参数不可重复--%>
		$("#nav li:nth-child(1)").addClass("active")

        <c:if test="${pagingVO != null}">
        if (${pagingVO.curentPageNo} == ${pagingVO.totalCount}) {
            $(".pagination li:last-child").addClass("disabled")
        };

        if (${pagingVO.curentPageNo} == ${1}) {
            $(".pagination li:nth-child(1)").addClass("disabled")
        };
        </c:if>

        function removeStudent(id) {
 			if(confirm('确认要删除该学生吗?')) {
				$.post("${pageContext.request.contextPath}/admin/removeStudent",{"id":id},function(data){
					alert("学生删除更新成功！");
					window.location.reload();
				});
			}
        }

        $("#sub").click(function () {
            $("#form1").submit();
        });
	</script>
</html>