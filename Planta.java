package mx.edu.utez.plantas;

import java.time.LocalDate;

public class Planta {

    private int idPlanta;
    private String nombre;
    private String tipo;
    private String color;
    private double precio;
    private String tama;
    private LocalDate fechaRegistro;

    public Planta(int idPlanta, String nombre, String tipo, String color, double precio, String tama, LocalDate fechaRegistro) {

        this.idPlanta = idPlanta;
        this.nombre = nombre;
        this.tipo = tipo;
        this.color = color;
        this.precio = precio;
        this.tama = tama;
        this.fechaRegistro = fechaRegistro;
    }

    public int getIdPlanta() {
        return idPlanta;
    }

    public String getNombre() {
        return nombre;
    }

    public String getTipo() {
        return tipo;
    }

    public String getColor() {
        return color;
    }

    public double getPrecio() {
        return precio;
    }

    public String getTamaño() {
        return tama;
    }

    public LocalDate getFechaRegistro() {
        return fechaRegistro;
    }

}