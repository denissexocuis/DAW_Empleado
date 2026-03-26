<%@taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core"%>

<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset= utf-8">
        <title>Proyecto Empleados</title>
    </head>
    <body>
        <h1>Proyecto Empleados</h1>
        <ul>
            <c:forEach var="emp" items="${empleados}">
                <li>${emp.idEmpleado} ${emp.nombre} ${emp.paterno} ${emp.materno}</li>
            </c:forEach>
        </ul>
    </body>
</html>
