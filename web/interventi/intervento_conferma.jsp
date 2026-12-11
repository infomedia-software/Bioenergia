<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%
    String id_intervento=Utility.elimina_null(request.getParameter("id_intervento")).trim();
    if(!id_intervento.matches("[1-9][0-9]*")){
        response.sendError(400,"Numero ticket non valido");
        return;
    }
%>
<!DOCTYPE html>
<html lang="it">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Conferma Ticket - Bioenergia</title>

        <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.2/css/all.min.css">

        <style>

            * {
                box-sizing: border-box;
            }

            body {
                margin: 0;
                padding: 25px 15px;
                font-family: Arial, sans-serif;
                background: #f1f5f9;
                color: #243447;
                min-height: 100vh;
                display: flex;
                align-items: center;
                justify-content: center;
            }

            .conferma-ticket {
                width: 100%;
                max-width: 550px;
                padding: 35px;
                background: #fff;
                border: 1px solid #e2e8f0;
                border-radius: 18px;
                box-shadow: 0 8px 35px rgba(0,0,0,.07);
                text-align: center;
            }

            .conferma-logo {
                max-width: 220px;
                width: 100%;
                margin-bottom: 30px;
            }

            .conferma-icona {
                display: flex;
                align-items: center;
                justify-content: center;
                width: 85px;
                height: 85px;
                margin: 0 auto 20px;
                background: #e8f7ed;
                color: #16a34a;
                border-radius: 50%;
                font-size: 42px;
            }

            .conferma-ticket h1 {
                margin: 0 0 12px;
                font-size: 28px;
                color: #166534;
            }

            .conferma-ticket p {
                font-size: 15px;
                line-height: 1.7;
                color: #64748b;
                margin: 12px 0;
            }

            .conferma-numero-box {
                margin: 25px 0;
                padding: 22px 15px;
                background: #f0f8ff;
                border: 1px solid #c7e3f8;
                border-radius: 12px;
            }

            .conferma-numero-label {
                font-size: 12px;
                font-weight: bold;
                letter-spacing: 1px;
                color: #64748b;
            }

            .conferma-numero {
                font-size: 42px;
                font-weight: bold;
                color: #0284c7;
                margin: 10px 0;
            }

            .conferma-numero-box small {
                font-size: 12px;
                color: #64748b;
                line-height: 1.5;
            }

            .conferma-ringraziamento {
                border-top: 1px solid #e2e8f0;
                margin-top: 25px;
                padding-top: 22px;
                font-size: 15px;
                font-weight: bold;
            }

            .conferma-ringraziamento i {
                color: #0284c7;
                margin-right: 5px;
            }

            .conferma-pulsante {
                display: flex;
                align-items: center;
                justify-content: center;
                gap: 10px;
                width: 100%;
                min-height: 48px;
                margin-top: 25px;
                padding: 14px;
                background: #0284c7;
                color: #fff;
                border-radius: 8px;
                text-decoration: none;
                font-size: 15px;
                font-weight: bold;
                transition: background .2s;
            }

            .conferma-pulsante:hover {
                background: #0369a1;
            }

            @media(max-width:767px){

                body {
                    padding: 15px;
                }

                .conferma-ticket {
                    padding: 25px 18px;
                }

                .conferma-ticket h1 {
                    font-size: 25px;
                }

                .conferma-logo {
                    max-width: 190px;
                }

            }

        </style>

    </head>

    <body>

        <div class="conferma-ticket">

            <img class="conferma-logo" src="<%=Utility.url%>/img/bioenergia.png" alt="Bioenergia">

            <div class="conferma-icona">
                <i class="fa-solid fa-check"></i>
            </div>

            <h1>Richiesta ricevuta!</h1>

            <p>
                Il tuo ticket di assistenza è stato registrato correttamente.
            </p>

            <div class="conferma-numero-box">

                <div class="conferma-numero-label">
                    NUMERO DEL TUO TICKET
                </div>

                <div class="conferma-numero">
                    #<%=id_intervento%>
                </div>

                <small>
                    Conserva questo numero per eventuali comunicazioni e per consultare lo stato della tua richiesta.
                </small>

            </div>

            <p>
                Il nostro team prenderà in carico la tua richiesta e ti contatterà per fornirti assistenza nel più breve tempo possibile.
            </p>

            <div class="conferma-ringraziamento">
                <i class="fa-solid fa-headset"></i>
                Grazie per aver scelto Bioenergia
            </div>
            <a class="conferma-pulsante" href="<%=Utility.url%>/ticket_login.jsp?id_intervento=<%=id_intervento%>"><i class="fa-solid fa-ticket"></i> Consulta il tuo ticket</a>
            
            <a class="conferma-pulsante" href="<%=Utility.url%>/interventi/aggiungi_intervento.jsp">
                <i class="fa-solid fa-plus"></i> Apri un nuovo Ticket
            </a>

        </div>

    </body>
</html>