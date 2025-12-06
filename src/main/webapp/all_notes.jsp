<%@page import="java.util.List"%>
<%@page import="org.hibernate.query.Query"%>
<%@page import="com.helper.FactoryProvider"%>
<%@page import="org.hibernate.Session"%>
<%@page import="com.entities.*"%>

<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<title>All Notes: Note Taker</title>

<%@include file="all_js_css.jsp"%>
</head>
<body>
	<div class="container">
		<%@include file="navbar.jsp"%>

		<h1 class="text-uppercase">All Notes</h1>

		<!-- SCRIPTLET tag to fetch the data -->


		<div class=row>

			<div class="col-12">

				<%
				Session s = FactoryProvider.getFactory().openSession();
				Query q = s.createQuery("from Note");
				List<Note> list = q.list();

				for (Note note : list) {
				%>

				<div class="card mt-3">
					<img src="img/note.png" style="max-width: 100px;"
						class="card-img-top ml-4 mt-4 mx-auto" alt="...">
					<div class="card-body px-5">			<!-- padding from left and right -->
						<h5 class="card-title"><%=note.getTitle()%>
						</h5>
						<p class="card-text"><%=note.getContent()%>
						</p>
<p><b class="text-primary"><%= note.getAddedDate() %></b></p>
						<div class="container text-center mt-2">
							<a href="DeleteServlet?note_id=<%=note.getId() %>" class="btn btn-danger">delete</a>
							 <a href="edit.jsp?note_id=<%=note.getId() %>" class="btn btn-primary">Update</a>

						</div>
					</div>
				</div>

				<%
				}
				s.close();
				%>

			</div>

		</div>



	</div>
</body>
</html>