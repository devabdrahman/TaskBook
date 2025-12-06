	<%@ page language="java" contentType="text/html; charset=UTF-8"
		pageEncoding="UTF-8"%>
	<!DOCTYPE html>
	<html>
	<head>
	
	<!-- Bootstrap CSS/JS -->
	<%@include file="all_js_css.jsp"%>
	<meta charset="UTF-8">
	<title>Add Notes</title>
	</head>
	<body>
		<div class="container">
			<%@include file="navbar.jsp"%>
			<br>
			<h1>Please fill your details</h1>
	
			<!-- form -->
	
			<form action="SaveNoteServlet" method="post">
				<div class="form-group">
					<label for="title">Enter title</label> <input required
						type="text" class="form-control" id="title" name="title"
						aria-describedby="emailHelp" placeholder="please enter here."> 
						
				</div>
				<div class="form-group">
					<label for="content">Content</label> 
	<textarea required name="content" id="content" class="form-control" style="height:300px;"></textarea>
				</div>
				
				<div class="container text-right">
				<button type="submit" class="btn btn-primary">Add</button>
				</div>
				
				
			</form>
	
		</div>
	
	</body>
	</html>