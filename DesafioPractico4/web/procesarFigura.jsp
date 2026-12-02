<%-- 
    Document   : procesarFigura
    Created on : 1 dic. 2026, 1:20:02 p. m.
    Author     : Bryan Nuñez
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title>JSP Page</title>
        
        <!-- Hoja de estilos -->
        <link rel="stylesheet" href="${pageContext.request.contextPath}/Estilo.css">
    </head>
    <body>
        
        <%
            // Captura de los parámetros enviados desde el formulario
            String datos[] = {
                request.getParameter("Numero 1"),
                request.getParameter("Numero 2"),
                request.getParameter("Numero 3"),
                request.getParameter("Numero 4")
            };
            
            // Lista para almacenar únicamente los valores numéricos positivos válidos
            java.util.List<Integer> nums = new java.util.ArrayList<>();
            
            // Se filtran y convierten los valores no vacíos y mayores que cero
            for (int i = 0; i < 4; i++){
                if (datos[i] != null && !datos[i].trim().isEmpty()) {
                    
                    int valor = Integer.parseInt(datos[i].trim());
                    if (valor > 0) {
                        nums.add(Integer.parseInt(datos[i].trim()));
                    }
                }
            }
            
            // Se ordenan los lados o medidas de menor a mayor para facilitar las comparaciones
            java.util.Collections.sort(nums);
            
            // Variables para cálculos geométricos y mensajes de salida
            double radio = 0; 
            double diametro = 0;
            double circunferencia = 0;
            double area = 0;
            double perimetro = 0;
            double semiperimetro = 0;
            
            String figura = "";
            String aviso = "";
            
            double PI = Math.PI;
            
            /* Se evalúa la cantidad de valores ingresados para identificar la figura 
               y hacer los calculos correspondientes*/
            switch(nums.size()) {
                case 1: {
                    // Cálculo para círculo a partir de un único valor (radio)
                    figura = "Circulo";
                    
                    radio = nums.get(0);
                    diametro = 2 * radio;
                    circunferencia = 2 * PI * radio;
                    area = PI * (radio * radio);
                    
                    break;
                }
                
                case 3: {
                    // Verificación y cálculo para triángulo según sus tres lados
                    int a = nums.get(0);
                    int b = nums.get(1);
                    int c = nums.get(2);
                    
                    if (a + b < c) {
                        figura = "Triangulo que no cumple la desigualdad triangular";
                        aviso = "La desigualdad triangular exige que la suma de dos lados sea mayor que el tercero (a + b > c).";
                        break;
                    }
                    else if (a == b && b == c) {
                        figura = "Triangulo Equilatero";
                    }
                    else if (a == b || b == c) {
                        figura = "Triangulo Isosceles";
                    }
                    else{
                        figura = "Triangulo Escaleno";
                    }
                    
                    // Cálculo del área mediante la fórmula de Herón
                    semiperimetro = (a + b + c) / 2.0;
                    double s = semiperimetro;
                    area = Math.sqrt(s * (s - a) * (s - b) * (s - c));
                    
                    break;
                }
                    
                case 4: {
                    // Verificación y cálculo para cuadriláteros (cuadrado o rectángulo)
                    int a = nums.get(0);
                    int b = nums.get(1);
                    int c = nums.get(2);
                    int d = nums.get(3);
                    
                    if (a == b && b == c && c == d) {
                        figura = "Cuadrado";
                        
                        int lado = a;
                        
                        perimetro = lado * 4;
                        area = (lado * lado);
                        
                    }
                    else if (a == b && c == d) {
                        figura = "Rectangulo";
                        
                        int altura = a;
                        int base = c;
                        
                        perimetro = 2 * (base + altura);
                        area = base * altura;
                        
                    }
                    else{
                        // Aviso cuando la cantidad de valores válidos no corresponde a una figura soportada
                        figura = "Cuadrilatero Invalido";
                        aviso = "Todos los lados deben ser iguales (cuadrado) o formar dos pares iguales (rectángulo).";
                    }
                    break;
                }
                default: {
                    figura = "Forma Invalida";
                    aviso = "Ingresa 1 valor positivo para un círculo, 3 para un triángulo o 4 para un cuadrilátero.";
                }
            }
        %>
        
        <!-- Contenedor de resultados y avisos -->
        <div class="resultados">
            <h1>La forma es: <b><%= figura %></b></h1>
            
            <!-- Se muestran únicamente las medidas calculadas -->
            <ul>
                <% if (radio > 0) { %>
                    <li><strong>Radio:</strong> <%= String.format("%.2f", radio) %></li>
                <% } %>
                <% if (diametro > 0) { %>
                    <li><strong>Diámetro:</strong> <%= String.format("%.2f", diametro) %></li>
                <% } %>
                <% if (circunferencia > 0) { %>
                    <li><strong>Circunferencia:</strong> <%= String.format("%.2f", circunferencia) %></li>
                <% } %>
                <% if (perimetro > 0) { %>
                    <li><strong>Perímetro:</strong> <%= String.format("%.2f", perimetro) %></li>
                <% } %>
                <% if (semiperimetro > 0) { %>
                    <li><strong>Semiperímetro:</strong> <%= String.format("%.2f", semiperimetro) %></li>
                    <% } %>
                <% if (area > 0) { %>
                    <li><strong>Área:</strong> <%= String.format("%.2f", area) %></li>
                <% } %>
            </ul>
            
            <!-- Mensaje de aviso en caso de ser necesario -->
            <% if (!aviso.isEmpty()) {%>
                <p><%= aviso %></p>
            <%}%>
        </div>
    </body>
</html>
