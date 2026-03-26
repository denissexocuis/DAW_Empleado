<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<%--Comentario JSP--%>

<%@ page language="java" contentType = "text/html; charset=utf-8" pageEncoding="utf-8"%>

<%-- imports necesarios --%>
<%@ page import="java.io.*, java.util.*" %>

<!--DOCTYPE html-->
<!--Comentario HTML-->
<html>
	<head>
		<title> Pruebita </title>
	</head>

	<body>

		<h2>Welcome to the jungle!</h2>

		<%-- Probar código java, dentro del JSP--%>
		<%= new String("La fecha es:") %>
		<%= new java.util.Date().toLocaleString() %>

		<br>
		<%= session.getId() %>

		<!--Diferencia entre poner el = y no ponerlo -->

		<%= "Do or do NOT."%>
		<br>
		<% out.println ("There is no try.");%>

		<br>
		<%= "One ring to rule them all".toUpperCase() %>

		<br>
		<%= "Usando typecasting" %>
		<%= (4 + 3)/(float)5 %>

		<br>
		<%="Determinar si un número es par, impar, nulo." %>

		<%
			int num = 6;

			if(num == 0){
				out.println(num + " Es nulo");
			}
			else{
				if(num % 2 == 0){
					out.println(num + " Es par");
				}
				else
					out.println(num + " Es impar");
			}
		%>	

		<!-- Las preguntas son... ¿SE PUEDE, ES RECOMENDABLE?... -->

        <%--
            class nodo {
                miembro dato;
                miembro ant;
                miembro sig;
            }
        --%>

        <h1>Proyecto Empleados</h1>
        <ul>
            <c:forEach var="emp" items="${empleados}">
                <li>${emp.idEmpleado} ${emp.nombre} ${emp.paterno} ${emp.materno}</li>
            </c:forEach>
        </ul>

    </body>
</html>
