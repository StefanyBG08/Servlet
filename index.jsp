<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<html>
<head>

    <title>Registro de Plantas</title>

    <link rel="stylesheet" href="css/estilo.css">

</head>
<body>

<div class="contenedor">

    <h1>Registro de Plantas</h1>



    <form action="PlantaServlet"
          method="post"
          onsubmit="return validar()">
        <label>Nombre de la planta:</label>

        <input type="text"
               id="nombre"
               name="nombre">
        <label>Tipo de planta:</label>

        <input type="text"
               id="tipo"
               name="tipo">
        <label>Color:</label>

        <input type="text"
               id="color"
               name="color">
        <label>Precio:</label>

        <input type="number"
               id="precio"
               name="precio">
        <label>Tamaño:</label>

        <select id="tamaño" name="tamaño">

            <option value="">
                Seleccione tamaño
            </option>

            <option>
                Pequeña
            </option>

            <option>
                Mediana
            </option>

            <option>
                Grande
            </option>
        </select>

        <button type="submit">
            Registrar Planta
        </button>
    </form>
</div>
<script>

    function validar(){


        let nombre = document.getElementById("nombre").value;
        let tipo = document.getElementById("tipo").value;
        let color = document.getElementById("color").value;
        let precio = document.getElementById("precio").value;
        let tamaño = document.getElementById("tamale").value;

        if(nombre==="" || tipo==="" || color==="" || precio==="" || tamaño===""){
            alert("Todos los campos son obligatorios");
            return false;
        }

        if(precio<=0){
            alert("El precio debe ser mayor a cero");
            return false;
        }
        return true;
    }
</script>
</body>
</html>