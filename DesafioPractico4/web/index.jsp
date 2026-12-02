<%-- 
    Document   : index
    Created on : 1 dic. 2026, 1:15:13 p. m.
    Author     : Bryan Nuñez
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title></title>
        
        <!-- Hoja de estilos -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/Estilo.css">
    </head>
    <body>
        
        <!-- Formulario que envía los datos a procesarFigura.jsp -->
        <form action="procesarFigura.jsp">
            <!-- Campos de entrada numéricos -->
            <input type="number" name="Numero 1">
            <input type="number" name="Numero 2">
            <input type="number" name="Numero 3">
            <input type="number" name="Numero 4">
            
            <!-- Botones de reiniciar y enviar -->
            <input type="reset" name="Reiniciar">
            <input type="submit" name="Enviar">
        </form>
    </body>
</html>
