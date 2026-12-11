<%@page import="beans.Intervento"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%
    String id_intervento=Utility.elimina_null((String)session.getAttribute("id_intervento"));

    if(!id_intervento.matches("[1-9][0-9]*")){
        response.sendRedirect(Utility.url+"/ticket_login.jsp");
        return;
    }

    Intervento i=GestioneIntervento.getIstanza().get_intervento(id_intervento);

    if(i==null || !id_intervento.equals(i.getId()) || !Intervento.tipologia_ticket.equals(i.getTipologia())){
        session.removeAttribute("id_ticket_cliente");
        response.sendRedirect(Utility.url+"/ticket_login.jsp");
        return;
    }

    response.setHeader("Cache-Control","no-store, no-cache, must-revalidate");
    response.setHeader("Pragma","no-cache");

    String situazione=Utility.elimina_null(i.getSituazione_nome());
    String colore=Utility.elimina_null(i.getSituazione_colore());
    
    if(situazione.equals(""))
        situazione="Richiesta ricevuta";

    if(!colore.matches("#[0-9a-fA-F]{6}"))
        colore="#64748b";
%>

<!DOCTYPE html>
<html lang="it">
    <head>
        <meta charset="UTF-8">
        <meta name="viewport" content="width=device-width, initial-scale=1.0">

        <title>Ticket #<%=id_intervento%> - Bioenergia</title>

        <jsp:include page="_importazioni.jsp"></jsp:include>

        <style>

            body {
                margin: 0;
                background: #f1f5f9;
                font-family: Arial, sans-serif;
                color: #243447;
            }

            .ticket-container {
                width: 100%;
                max-width: 850px;
                margin: 30px auto;
                padding: 0 15px;
                box-sizing: border-box;
            }

            .ticket-header {
                display: flex;
                align-items: center;
                justify-content: space-between;
                gap: 15px;
                padding: 20px;
                background: #fff;
                border-radius: 12px;
                border: 1px solid #e2e8f0;
                margin-bottom: 20px;
            }

            .ticket-logo {
                width: 190px;
                max-width: 65%;
            }

            .ticket-esci {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 10px 15px;
                background: #f1f5f9;
                border-radius: 7px;
                color: #475569;
                font-size: 14px;
                text-decoration: none;
            }

            .ticket-box {
                background: #fff;
                border: 1px solid #e2e8f0;
                border-radius: 12px;
                padding: 22px;
                margin-bottom: 18px;
                box-shadow: 0 3px 12px rgba(0,0,0,.025);
            }

            .ticket-titolo {
                display: flex;
                align-items: center;
                gap: 15px;
            }

            .ticket-icona {
                display: flex;
                align-items: center;
                justify-content: center;
                flex: 0 0 65px;
                height: 65px;
                background: #eaf5ff;
                color: #0284c7;
                border-radius: 12px;
                font-size: 28px;
            }

            .ticket-titolo small {
                color: #64748b;
                font-size: 13px;
            }

            .ticket-titolo h1 {
                margin: 5px 0 0;
                font-size: 28px;
                color: #243447;
            }

            .ticket-stato {
                margin-top: 22px;
                padding: 18px;
                background: #f8fafc;
                border-left: 5px solid <%=colore%>;
                border-radius: 8px;
            }

            .ticket-stato-label {
                font-size: 11px;
                font-weight: bold;
                letter-spacing: 1px;
                color: #64748b;
                margin-bottom: 10px;
            }

            .ticket-stato-valore {
                display: inline-flex;
                align-items: center;
                gap: 8px;
                padding: 9px 15px;
                background: <%=colore%>;
                color: #fff;
                font-size: 16px;
                font-weight: bold;
                border-radius: 7px;
            }

            .ticket-box h2 {
                font-size: 18px;
                margin: 0 0 18px;
                padding-bottom: 14px;
                border-bottom: 1px solid #e2e8f0;
                color: #243447;
            }

            .ticket-box h2 i {
                color: #0284c7;
                margin-right: 7px;
            }

            .ticket-oggetto {
                font-size: 17px;
                font-weight: bold;
                margin-bottom: 12px;
            }

            .ticket-descrizione {
                font-size: 15px;
                line-height: 1.7;
                color: #475569;
                white-space: pre-wrap;
                overflow-wrap: anywhere;
            }

            .ticket-comunicazione {
                padding: 18px;
                border: 1px solid #cce3f5;
                background: #f0f8ff;
                border-radius: 9px;
            }

            .ticket-comunicazione-autore {
                display: flex;
                align-items: center;
                gap: 8px;
                font-size: 14px;
                font-weight: bold;
                color: #0369a1;
                margin-bottom: 12px;
            }

            .ticket-comunicazione-testo {
                color: #334155;
                font-size: 15px;
                line-height: 1.7;
                white-space: pre-wrap;
                overflow-wrap: anywhere;
            }

            .ticket-nessuna-comunicazione {
                text-align: center;
                padding: 25px 15px;
                background: #f8fafc;
                border-radius: 8px;
                color: #94a3b8;
                font-size: 14px;
                line-height: 1.6;
            }

            .ticket-nessuna-comunicazione i {
                display: block;
                font-size: 30px;
                margin-bottom: 12px;
            }

            .ticket-powered {
                text-align: center;
                color: #94a3b8;
                font-size: 12px;
                padding: 15px;
            }

            .ticket-powered a {
                color: #64748b;
                text-decoration: none;
            }

            @media(max-width:767px){

                .ticket-container {
                    margin: 15px auto;
                    padding: 0 10px;
                }

                .ticket-header {
                    padding: 15px;
                }

                .ticket-logo {
                    width: 150px;
                }

                .ticket-box {
                    padding: 17px;
                }

                .ticket-titolo h1 {
                    font-size: 24px;
                }

                .ticket-icona {
                    flex-basis: 55px;
                    height: 55px;
                    font-size: 24px;
                }

                .ticket-comunicazione {
                    padding: 14px;
                }
            }

        </style>

    </head>

    <body>

        <div class="ticket-container">

            <div class="ticket-header">

                <img class="ticket-logo" src="<%=Utility.url%>/img/bioenergia.png" alt="Bioenergia">

                <a class="ticket-esci" href="<%=Utility.url%>/__ticket_logout.jsp"><i class="fa-solid fa-right-from-bracket"></i> Esci</a>

            </div>

            <div class="ticket-box">

                <div class="ticket-titolo">

                    <div class="ticket-icona">
                        <i class="fa-solid fa-ticket"></i>
                    </div>

                    <div>
                        <small>Assistenza Clienti</small>
                        <h1>Ticket #<%=id_intervento%></h1>
                    </div>

                </div>

                <div class="ticket-stato">

                    <div class="ticket-stato-label">
                        STATO DI AVANZAMENTO DELLA RICHIESTA
                    </div>

                    <div class="ticket-stato-valore">
                        <i class="fa-solid fa-circle-info"></i><%=situazione%>
                    </div>

                </div>

            </div>

            <div class="ticket-box">

                <h2><i class="fa-solid fa-clipboard-list"></i> Descrizione del ticket</h2>

                <div class="ticket-oggetto"><%=i.getTitolo()%></div>

                <div class="ticket-descrizione"><%=i.getDescrizione()%></div>

            </div>

            <div class="ticket-box">

                <h2><i class="fa-solid fa-comments"></i> Comunicazioni da Bioenergia</h2>

                <%if(!i.getNote().trim().equals("")){%>

                    <div class="ticket-comunicazione">

                        <div class="ticket-comunicazione-autore">
                            <i class="fa-solid fa-headset"></i>
                            Assistenza Bioenergia
                        </div>

                        <div class="ticket-comunicazione-testo"><%=i.getNote()%></div>

                    </div>

                <%}else{%>

                    <div class="ticket-nessuna-comunicazione">
                        <i class="fa-regular fa-comment-dots"></i>
                        Al momento non ci sono comunicazioni relative al tuo ticket.
                        <br>
                        Eventuali aggiornamenti saranno disponibili in questa sezione.
                    </div>

                <%}%>

            </div>

            <div class="ticket-powered">
                Powered by <a href="https://www.infomediatek.it" target="_blank" rel="noopener noreferrer">Infomedia</a>
            </div>

        </div>

    </body>
</html>