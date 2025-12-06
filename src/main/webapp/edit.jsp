<%@ page language="java" contentType="text/html; charset=UTF-8"
	pageEncoding="UTF-8"%>
<%@ page import="com.helper.*,org.hibernate.*,com.entities.*"%>
<!DOCTYPE html>
<html>
<head>
<meta charset="UTF-8">
<link href="CSS/style.css" rel="stylesheet">
<%@include file="all_js_css.jsp"%>
<title>Insert title here</title>
</head>
<body>

	<div class="container">
		<%@include file="navbar.jsp"%>

		<h1>This is Edit page</h1>
		<%
			int noteId = Integer.parseInt(request.getParameter("note_id").trim());
		Session s = FactoryProvider.getFactory().openSession();
		
		Note note = s.get(Note.class,noteId);
		
		%>
		<!-- form -->



		<form action="UpdateServlet" method="post">

		<input type="hidden" value="<%= note.getId() %>" name="noteId"/>	
			<div class="form-group">
				<label for="title">Enter title</label> <input required type="text"
					class="form-control" id="title" name="title"
					aria-describedby="emailHelp" placeholder="please enter here."
					value="<%=note.getTitle() %>" />

			</div>
			<div class="form-group">
				<label for="content">Content</label>
				<textarea required name="content" id="content" class="form-control"
					style="height: 300px;"><%=note.getContent()%></textarea>
			</div>

			<div class="container text-right">
				<button type="submit" class="btn btn-success">Save Your note</button>
			</div>


		</form>
	</div>
</body>
</html>