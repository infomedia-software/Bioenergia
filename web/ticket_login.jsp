<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<!DOCTYPE html>

<%
    String id_intervento=Utility.elimina_null(request.getParameter("id_intervento")).trim();
    if(!id_intervento.matches("[1-9][0-9]*"))
        id_intervento="";
%>

<html lang="it">
    <head>
        <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">
        <title>Assistenza Clienti - <%=Utility.nome_software%></title>

        <jsp:include page="_importazioni.jsp"></jsp:include>

        <style>
            .ticket-login-descrizione {
                font-size: 14px;
                line-height: 1.6;
                color: #64748b;
                text-align: center;
                margin: 15px 0 25px;
            }

            .ticket-login-icona {
                display: flex;
                align-items: center;
                justify-content: center;
                width: 65px;
                height: 65px;
                margin: 15px auto;
                background: #eaf5ff;
                color: #0284c7;
                border-radius: 50%;
                font-size: 28px;
            }

            .ticket-login-info {
                background: #f1f5f9;
                border-radius: 8px;
                padding: 12px;
                margin-top: 20px;
                font-size: 12px;
                line-height: 1.6;
                color: #64748b;
                text-align: left;
            }

            .ticket-login-info i {
                color: #0284c7;
                margin-right: 5px;
            }

            #login input {
                box-sizing: border-box;
                width: 100%;
            }

            #login button {
                width: 100%;
                margin-top: 15px;
            }
        </style>
    </head>

    <body>

        <div id="container">

            <jsp:include page="_loader.jsp"></jsp:include>

            <div id="login">

                <div class="box">
                    <h1><img src="<%=Utility.url%>/img/bioenergia.png" style="width:100%;" alt="Bioenergia"></h1>
                    <div class="ticket-login-icona">
                        <i class="fa-solid fa-headset"></i>
                    </div>
                    <h2>Assistenza Clienti</h2>
                    <div class="ticket-login-descrizione">
                        Consulta lo stato della tua richiesta di assistenza inserendo il tuo indirizzo email e il numero del ticket.
                    </div>
                    <form action="<%=Utility.url%>/__login_ticket.jsp" method="post" onsubmit="mostra_loader();">
                        <div class="etichetta"><i class="fa-solid fa-envelope"></i> Indirizzo email</div>
                        <input type="email" name="email" placeholder="Inserisci il tuo indirizzo email" autocomplete="email" autofocus required>
                        <div class="etichetta"><i class="fa-solid fa-hashtag"></i> Numero ticket</div>
                        <input type="text" name="id_intervento" inputmode="numeric" pattern="[1-9][0-9]*" placeholder="Es. 125" value="<%=id_intervento%>" required>
                        <button type="submit"><i class="fa-solid fa-arrow-right-to-bracket"></i> Accedi al ticket</button>
                        <%if("si".equals(request.getParameter("errore"))){%>
                            <div id="errore">
                                Indirizzo email o numero ticket non validi. Verifica i dati inseriti e riprova.
                            </div>
                        <%}%>
                    </form>
                    <div class="ticket-login-info">
                        <i class="fa-solid fa-circle-info"></i>
                        Utilizza lo stesso indirizzo email fornito durante l'apertura della richiesta di assistenza. Il numero del ticket ti è stato comunicato al momento della registrazione.
                    </div>

                </div>

                <div id="powered">
                    Powered by <a href="https://www.infomediatek.it" target="_blank">Infomedia</a>
                </div>

            </div>

        </div>

    </body>
</html>