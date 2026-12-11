<%@page import="beans.Soggetto"%>
<%@page import="utility.Utility"%>
<% String rif=Utility.elimina_null(request.getParameter("rif")).trim().toUpperCase();
   String idrif=Utility.elimina_null(request.getParameter("idrif")).trim().toUpperCase();
   Soggetto utente=(Soggetto)session.getAttribute("utente");
%>
<style>
    .ticket-upload-box {
    padding: 20px;
    text-align: center;
    box-sizing: border-box;
}

.ticket-upload-icona {
    display: flex;
    align-items: center;
    justify-content: center;
    width: 75px;
    height: 75px;
    margin: 0 auto 15px;
    border-radius: 50%;
    background: #eaf5ff;
    color: #0284c7;
    font-size: 32px;
}

.ticket-upload-box h2 {
    font-size: 23px;
    color: #243447;
    margin: 0 0 12px;
}

.ticket-upload-descrizione {
    font-size: 15px;
    line-height: 1.6;
    color: #64748b;
    margin: 0 auto 20px;
    max-width: 500px;
}

.ticket-upload-area {
    background: #f5faff;
    border: 2px dashed #a3c9e8;
    border-radius: 12px;
    padding: 25px 20px;
}

.ticket-upload-icona-area {
    font-size: 35px;
    color: #0284c7;
    margin-bottom: 10px;
}

.ticket-upload-area h3 {
    font-size: 17px;
    color: #0284c7;
    margin: 5px 0;
}

.ticket-upload-area p {
    font-size: 13px;
    color: #64748b;
    margin: 8px 0 18px;
}

.ticket-upload-area .pulsante_upload {
    display: flex !important;
    align-items: center;
    justify-content: center;
    gap: 10px;
    float: none !important;
    width: 100%;
    min-height: 50px;
    padding: 12px;
    margin: 0 !important;
    background: #0284c7 !important;
    color: #fff !important;
    border: 0;
    border-radius: 8px;
    font-size: 16px;
    font-weight: bold;
    cursor: pointer;
    box-sizing: border-box;
}

.ticket-upload-area .pulsante_upload:hover {
    background: #0369a1 !important;
}

.ticket-upload-area small {
    display: block;
    margin-top: 10px;
    font-size: 12px;
    color: #64748b;
}

.ticket-upload-info {
    display: flex;
    align-items: flex-start;
    gap: 10px;
    text-align: left;
    margin-top: 18px;
    padding: 12px;
    background: #f1f5f9;
    border-radius: 8px;
    color: #64748b;
    font-size: 13px;
    line-height: 1.5;
}

.ticket-upload-info i {
    color: #0284c7;
    margin-top: 3px;
}

@media(max-width:767px) {
    .ticket-upload-box {
        padding: 12px;
    }

    .ticket-upload-box h2 {
        font-size: 21px;
    }

    .ticket-upload-area {
        padding: 20px 12px;
    }
}
.ticket-upload-azioni {
    margin-top: 25px;
    padding-top: 20px;
    border-top: 1px solid #e2e8f0;
    text-align: center;
}

.pulsante-senza-allegati {
    display: inline-flex;
    align-items: center;
    justify-content: center;
    gap: 10px;
    padding: 12px 22px;
    background: #f1f5f9;
    color: #475569;
    border: 1px solid #cbd5e1;
    border-radius: 8px;
    font-size: 14px;
    font-weight: 600;
    cursor: pointer;
    transition: all 0.2s ease;
}

.pulsante-senza-allegati:hover {
    background: #e2e8f0;
    color: #1e293b;
}

@media (max-width: 767px) {
    .pulsante-senza-allegati {
        width: 100%;
        box-sizing: border-box;
    }
}
</style>

<script>
    function aggiorna_allegati<%=rif%>_<%=idrif%>(){
        <% if(utente!=null){%>
            location.href="<%=Utility.url%>/interventi/intervento.jsp?id_intervento=<%=idrif%>";
        <%}else{%>
            location.href="<%=Utility.url%>/interventi/intervento_conferma.jsp?id_intervento=<%=idrif%>";
        <%}%>
    }
</script>
<div class="ticket-upload-box">

    <div class="ticket-upload-icona">
        <i class="fa-solid fa-camera"></i>
    </div>

    <h2>Allega foto al tuo ticket</h2>

    <p class="ticket-upload-descrizione">
        Aiutaci a comprendere meglio il problema riscontrato.
        Allega una o più foto dell'impianto, del guasto o dell'eventuale messaggio di errore.
    </p>

    <div class="ticket-upload-area">

        <i class="fa-solid fa-images ticket-upload-icona-area"></i>

        <h3>Scatta o seleziona le tue foto</h3>

        <p>Puoi allegare più file contemporaneamente</p>

        <jsp:include page="../_nuovo_allegato.jsp">
            <jsp:param name="rif" value="<%=rif%>"/>
            <jsp:param name="idrif" value="<%=idrif%>"/>
        </jsp:include>

        <small>Dimensione massima: 10 MB per file</small>

    </div>

    <div class="ticket-upload-info">
        <i class="fa-solid fa-circle-info"></i>
        <span>Le foto ci aiuteranno a valutare la tua richiesta e a fornirti un'assistenza più precisa.</span>
    </div>
    <div class="ticket-upload-azioni">
        <button type="button" class="pulsante-senza-allegati"
                onclick="location.href='<%=Utility.url%>/interventi/intervento_conferma.jsp?id_intervento=<%=idrif%>';">
            Continua senza allegati
            <i class="fa-solid fa-arrow-right"></i>
        </button>
    </div>
</div>