<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.ArrayList" %>
<%@ page import="java.util.Collections" %>
<%@ page import="java.util.List" %>
<%@ page import="java.util.Locale" %>

<%
    String[] raw = {
        request.getParameter("v1"),
        request.getParameter("v2"),
        request.getParameter("v3"),
        request.getParameter("v4")
    };

    List<Double> nums = new ArrayList<>();
    String error = null;

    for (String item : raw) {
        if (item != null && !item.trim().isEmpty()) {
            try {
                double val = Double.parseDouble(item.trim().replace(",", "."));
                if (val <= 0) {
                    error = "Los valores deben ser mayores que cero.";
                    break;
                }
                nums.add(val);
            } catch (NumberFormatException ex) {
                error = "Solo se permiten números válidos.";
                break;
            }
        }
    }

    String nombreFigura = "";
    List<String> datos = new ArrayList<>();

    if (error == null) {
        if (nums.isEmpty()) {
            error = "Debes ingresar al menos un valor.";
        } else if (nums.size() == 1) {
            double r = nums.get(0);
            double d = r * 2.0;
            double c = 2.0 * Math.PI * r;
            double a = Math.PI * r * r;

            nombreFigura = "Círculo";
            datos.add(String.format(Locale.US, "Radio: %.2f", r));
            datos.add(String.format(Locale.US, "Diámetro: %.2f", d));
            datos.add(String.format(Locale.US, "Circunferencia: %.2f", c));
            datos.add(String.format(Locale.US, "Área: %.2f", a));
        } else if (nums.size() == 2) {
            error = "Con dos valores no se identifica ninguna figura.";
        } else if (nums.size() == 3) {
            Collections.sort(nums);
            double l1 = nums.get(0);
            double l2 = nums.get(1);
            double l3 = nums.get(2);

            if (l1 + l2 > l3) {
                nombreFigura = "Triángulo";
                String tipo;
                if (l1 == l2 && l2 == l3) {
                    tipo = "Equilátero";
                } else if (l1 == l2 || l2 == l3 || l1 == l3) {
                    tipo = "Isósceles";
                } else {
                    tipo = "Escaleno";
                }

                double s = (l1 + l2 + l3) / 2.0;
                double area = Math.sqrt(s * (s - l1) * (s - l2) * (s - l3));

                datos.add("Tipo: " + tipo);
                datos.add(String.format(Locale.US, "Lados: %.2f, %.2f, %.2f", l1, l2, l3));
                datos.add(String.format(Locale.US, "Semiperímetro: %.2f", s));
                datos.add(String.format(Locale.US, "Área: %.2f", area));
            } else {
                error = "Esos tres lados no forman un triángulo válido.";
            }
        } else if (nums.size() == 4) {
            Collections.sort(nums);
            double x0 = nums.get(0);
            double x1 = nums.get(1);
            double x2 = nums.get(2);
            double x3 = nums.get(3);

            if (x0 == x3) {
                nombreFigura = "Cuadrado";
                double perimetro = x0 * 4.0;
                double area = x0 * x0;

                datos.add(String.format(Locale.US, "Lado: %.2f", x0));
                datos.add(String.format(Locale.US, "Perímetro: %.2f", perimetro));
                datos.add(String.format(Locale.US, "Área: %.2f", area));
            } else if (x0 == x1 && x2 == x3) {
                nombreFigura = "Rectángulo";
                double alto = x0;
                double ancho = x2;
                double perimetro = 2.0 * (ancho + alto);
                double area = ancho * alto;

                datos.add(String.format(Locale.US, "Ancho: %.2f", ancho));
                datos.add(String.format(Locale.US, "Alto: %.2f", alto));
                datos.add(String.format(Locale.US, "Perímetro: %.2f", perimetro));
                datos.add(String.format(Locale.US, "Área: %.2f", area));
            } else {
                error = "Los cuatro valores no corresponden a un cuadrado ni a un rectángulo.";
            }
        }
    }
%>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Resultado</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="caja">
        <h1>Resultado</h1>

        <% if (error != null) { %>
            <div class="error-box">
                <p><%= error %></p>
            </div>
        <% } else { %>
            <div class="ok-box">
                <h2><%= nombreFigura %></h2>
                <ul>
                    <% for (String fila : datos) { %>
                        <li><%= fila %></li>
                    <% } %>
                </ul>
            </div>
        <% } %>

        <div class="botones">
            <a href="index.jsp" class="volver">Volver</a>
        </div>
    </div>
</body>
</html>