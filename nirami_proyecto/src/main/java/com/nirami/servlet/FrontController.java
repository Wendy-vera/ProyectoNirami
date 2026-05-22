package com.nirami.servlet;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import org.thymeleaf.TemplateEngine;
import org.thymeleaf.context.WebContext;
import org.thymeleaf.templatemode.TemplateMode;
import org.thymeleaf.templateresolver.WebApplicationTemplateResolver;
import org.thymeleaf.web.servlet.JakartaServletWebApplication;
import java.io.IOException;

@WebServlet(urlPatterns = {
    "/",
    "/index",
    "/login",
    "/registro",
    "/perfil",
    "/categorias",
    "/carrito",
    "/producto"
})
public class FrontController extends HttpServlet {

    private TemplateEngine templateEngine;

    @Override
    public void init() throws ServletException {
        JakartaServletWebApplication app =
            JakartaServletWebApplication.buildApplication(getServletContext());

        WebApplicationTemplateResolver resolver =
            new WebApplicationTemplateResolver(app);
        resolver.setTemplateMode(TemplateMode.HTML);
        resolver.setPrefix("/WEB-INF/views/");
        resolver.setSuffix(".jbs");
        resolver.setCharacterEncoding("UTF-8");
        resolver.setCacheable(false);

        templateEngine = new TemplateEngine();
        templateEngine.setTemplateResolver(resolver);
    }

    @Override
    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("text/html;charset=UTF-8");

        String uri = request.getServletPath();
        String vista;

        switch (uri) {
            case "/login":    vista = "Client/login";      break;
            case "/registro": vista = "Client/registro";   break;
            case "/perfil":   vista = "Client/perfil";     break;
            case "/categorias": vista = "Client/categorias"; break;
            case "/carrito":  vista = "Client/carrito";    break;
            case "/producto": vista = "Client/producto";   break;
            default:          vista = "Client/index";      break;
        }

        JakartaServletWebApplication app =
            JakartaServletWebApplication.buildApplication(getServletContext());
        WebContext ctx = new WebContext(
            app.buildExchange(request, response),
            request.getLocale()
        );

        templateEngine.process(vista, ctx, response.getWriter());
    }

    @Override
    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        doGet(request, response);
    }
}
