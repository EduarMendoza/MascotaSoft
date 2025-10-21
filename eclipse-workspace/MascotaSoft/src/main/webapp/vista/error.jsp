<%-- 
    Document   : error
    Created on : 19/09/2025, 12:39:59 p. m.
    Author     : Eduar Mendoza
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <title> ❌ERROR❌</title>
    </head>
    <body style="text-align: left;">
        <main class="card shake" role="alert" aria-live="polite">
            <h1><span class="oops" aria-hidden="true"> ️❌</span> ERROR:  <span class="chip" title="Sí, con typo a propósito"></span></h1>
            <p> al iniciar sesion.</p>

            <p class="muted">Posible causa :</p>
            <ul>
                <li>  usuario y contraseña son incorrectos</li> 
                <p> <b>NOTA:</b> recuerde que el usuario y contraseña deben ser los mismo que uso al momento de registrarse</p>

            </ul>
            <p> <code>ERROR AL INGRESAR CREDENCIALES</code>.</p>
            <div class="actions">
                <a class="btn primary" href="../login.jsp">Volver a intentarlo</a>

            </div>

            <footer style="text-align: center;">
                <h1>gracias</h1>
            </footer>
        </main>


    </body>
</html>
