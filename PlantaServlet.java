package mx.edu.utez.plantas;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.time.LocalDate;

@WebServlet("/PlantaServlet")

public class PlantaServlet extends HttpServlet {

    @Override
    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        // Recibir datos del formulario
        String nombre = request.getParameter("nombre");

        String tipo = request.getParameter("tipo");

        String color = request.getParameter("color");

        double precio = Double.parseDouble(
                request.getParameter("precio")
        );

        String tama = request.getParameter("tama");

        // Datos generados automáticamente
        int idPlanta = (int)(Math.random()*1000);

        LocalDate fechaRegistro = LocalDate.now();

        // Crear objeto Planta
        Planta planta = new Planta(idPlanta, nombre, tipo, color, precio, tama, fechaRegistro);

        // Enviar objeto al JSP
        request.setAttribute("planta", planta);

        request.getRequestDispatcher("resultado.jsp").forward(request,response);
    }

}