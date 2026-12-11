<%@page import="beans.Soggetto"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/plain" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%
    request.setCharacterEncoding("UTF-8");

    Soggetto utente=(Soggetto)session.getAttribute("utente");

    if(utente==null){
        response.setStatus(401);
        out.print("Sessione scaduta");
        return;
    }

    if(!utente.is_amministratore() && !utente.is_gestore()){
        response.setStatus(403);
        out.print("Operazione non autorizzata");
        return;
    }

    String id_intervento=Utility.elimina_null(request.getParameter("id_intervento"));
    String id_tecnico=Utility.elimina_null(request.getParameter("id_tecnico"));
    String operazione=Utility.elimina_null(request.getParameter("operazione"));

    if(!id_intervento.matches("\\d+") || !id_tecnico.matches("\\d+")){
        response.setStatus(400);
        out.print("Parametri non validi");
        return;
    }

    if(GestioneIntervento.getIstanza().get_intervento(id_intervento)==null){
        response.setStatus(404);
        out.print("Intervento non trovato");
        return;
    }

    String risultato="";

    if(operazione.equals("assegna")){
        risultato=GestioneIntervento.getIstanza().assegna_tecnico(id_intervento,id_tecnico);
    }else if(operazione.equals("rimuovi")){
        risultato=GestioneIntervento.getIstanza().rimuovi_tecnico(id_intervento,id_tecnico);
    }else{
        response.setStatus(400);
        out.print("Operazione non valida");
        return;
    }

    if(risultato.equals("")){
        out.print("OK");
    }else{
        response.setStatus(500);
        out.print("Errore durante l'operazione");
    }
%>
