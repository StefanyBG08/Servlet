<%@ page import="mx.edu.utez.plantas.Planta" %>
<%@ page contentType="text/html;charset=UTF-8" language="java"%>
<!DOCTYPE html>

<html>

<head>

    <title>Resultado</title>

    <link rel="stylesheet" href="css/estilo.css">

</head>


<body>


<div class="tarjeta">


    <h1>🌱 Planta Registrada</h1>



    <%

        Planta planta =
                (Planta)request.getAttribute("planta");

    %>



    <p>
        <b>ID:</b>
        <%=planta.getIdPlanta()%>
    </p>


    <p>
        <b>Nombre:</b>
        <%=planta.getNombre()%>
    </p>


    <p>
        <b>Tipo:</b>
        <%=planta.getTipo()%>
    </p>


    <p>
        <b>Color:</b>
        <%=planta.getColor()%>
    </p>


    <p>
        <b>Precio:</b>
        $<%=planta.getPrecio()%>
    </p>


    <p>
        <b>Tamaño:</b>
        <%=planta.getTamaño()%>
    </p>


    <p>
        <b>Fecha registro:</b>
        <%=planta.getFechaRegistro()%>
    </p>



    <a href="index.jsp">
        Registrar otra planta
    </a>



</div>


</body>

</html>
