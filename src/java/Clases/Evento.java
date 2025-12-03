/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/Classes/Class.java to edit this template
 */
package Clases;

import java.time.LocalDateTime;

/**
 *
 * @author Josué
 */
public class Evento {
    
    public int id;
    public String nombre;
    public String descripcion;
    public LocalDateTime fecha;
    public String foto;
    public String ubicacion;
    public int entradasTotales;
    public int entradasDisponibles;
    public double precio;
    
    
        public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getNombre() {
        return nombre; }
    
    public void setNombre(String nombre) {
        this.nombre = nombre; }

    public String getDescripcion() { 
        return descripcion; }
    public void setDescripcion(String descripcion) { 
        this.descripcion = descripcion; }

    public LocalDateTime getFecha() { 
        return fecha; }
    public void setFecha(LocalDateTime fecha) { 
        this.fecha = fecha; }

    public String getFoto() { 
        return foto; }
    public void setFoto(String foto) { 
        this.foto = foto; }

    public String getUbicacion() { return ubicacion; }
    public void setUbicacion(String ubicacion) { 
        this.ubicacion = ubicacion; }

    public int getEntradasTotales() { 
        return entradasTotales; }
    public void setEntradasTotales(int entradasTotales) { 
        this.entradasTotales = entradasTotales; }

    public int getEntradasDisponibles() { 
        return entradasDisponibles; }
    public void setEntradasDisponibles(int entradasDisponibles) { 
        this.entradasDisponibles = entradasDisponibles; }

    public double getPrecio() { 
        return precio; }
    public void setPrecio(double precio) { this.precio = precio; }
    
}
