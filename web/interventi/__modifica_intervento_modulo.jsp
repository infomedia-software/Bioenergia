<%@page import="beans.Intervento"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="beans.Soggetto"%>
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


    String id_intervento_modulo=Utility.elimina_null(request.getParameter("id_intervento_modulo"));
    String campo_da_modificare=Utility.elimina_null(request.getParameter("campo_da_modificare"));
    String new_valore=Utility.elimina_null(request.getParameter("new_valore"));

    String modificato=Utility.getIstanza().query("UPDATE intervento_modulo set "+campo_da_modificare+"="+Utility.is_null(new_valore)+" WHERE id="+Utility.is_null(id_intervento_modulo));
    
    if(modificato.equals("")){
        out.print("OK");
    }else{
        response.setStatus(500);
        out.print("Errore durante il salvataggio");
    }
%>
