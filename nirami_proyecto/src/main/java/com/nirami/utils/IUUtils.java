package com.nirami.utils;

public class IUUtils {
    public static String getHeader() {
        return "<header class=\"header-nirami\">" +
               "    <h1 class=\"logo\">NIRAMI</h1>" +
               "    <nav>" +
               "        <a href=\"/index\">Inicio</a>" +
               "        <a href=\"/categorias\">Categorías</a>" +
               "        <a href=\"/carrito\">Compras</a>" +
               "        <a href=\"/favoritos\">Favoritos</a>" +
               "        <a href=\"/perfil\">Perfil</a>" +
               "    </nav>" +
               "    <a href=\"/login\" class=\"btn-header\">Cerrar sesión</a>" +
               "</header>";
    }
}