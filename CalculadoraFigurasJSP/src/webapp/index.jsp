<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<!DOCTYPE html>
<html lang="es">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Figuras Geométricas</title>
    <link rel="stylesheet" href="css/estilos.css">
</head>
<body>
    <div class="caja">
        <h1>Identificación y Cálculo de Figuras</h1>
        <p class="nota">Escribe entre 1 y 4 números positivos en el orden que prefieras.</p>

        <form action="procesarFigura.jsp" method="post">
            <div class="campos">
                <div class="campo">
                    <label for="v1">Campo 1</label>
                    <input type="number" id="v1" name="v1" step="any">
                </div>
                <div class="campo">
                    <label for="v2">Campo 2</label>
                    <input type="number" id="v2" name="v2" step="any">
                </div>
                <div class="campo">
                    <label for="v3">Campo 3</label>
                    <input type="number" id="v3" name="v3" step="any">
                </div>
                <div class="campo">
                    <label for="v4">Campo 4</label>
                    <input type="number" id="v4" name="v4" step="any">
                </div>
            </div>

            <div class="botones">
                <button type="submit">Calcular</button>
                <button type="reset" class="limpiar">Limpiar</button>
            </div>
        </form>
    </div>
</body>
</html>