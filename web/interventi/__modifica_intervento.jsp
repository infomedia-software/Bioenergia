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
    
    String id_intervento=Utility.elimina_null(request.getParameter("id_intervento"));
    String campo_da_modificare=Utility.elimina_null(request.getParameter("campo_da_modificare"));
    String new_valore=Utility.elimina_null(request.getParameter("new_valore"));
    
    if(!id_intervento.matches("\\d+")){
        response.setStatus(400);
        out.print("ID intervento non valido");
        return;
    }

    Intervento i=GestioneIntervento.getIstanza().get_intervento(id_intervento);

    if(i==null || i.getId()==null || i.getId().equals("")){
        response.setStatus(404);
        out.print("Intervento non trovato");
        return;
    }
    
    String modificato=Utility.getIstanza().query("UPDATE intervento set "+campo_da_modificare+"="+Utility.is_null(new_valore)+" WHERE id="+Utility.is_null(id_intervento));
    if(campo_da_modificare.equals("firma_cliente"))
        Utility.getIstanza().query("UPDATE intervento set firma_cliente_data_ora=NOW() WHERE id="+Utility.is_null(id_intervento));
    
    if(campo_da_modificare.equals("sottotipologia")){
        Utility.getIstanza().query("DELETE FROM intervento_tecnico WHERE id_intervento="+Utility.is_null(id_intervento));
        Utility.getIstanza().query("DELETE FROM intervento_modulo WHERE id_intervento="+Utility.is_null(id_intervento));
        GestioneIntervento.getIstanza().crea_intervento_modulo(id_intervento, new_valore);
    }
    if(campo_da_modificare.equals("id_situazione")){
        if(new_valore.equals(Intervento.id_situazione_inizio_lavoro)){
            Utility.getIstanza().query("UPDATE intervento_modulo set data_sopralluogo=DATE(NOW()) WHERE id="+Utility.is_null(i.getId_intervento_modulo()));
            Utility.getIstanza().query("UPDATE intervento set data_inizio=NOW() WHERE id="+Utility.is_null(id_intervento));
        }
        if(new_valore.equals(Intervento.id_situazione_fine_lavoro)){
            Utility.getIstanza().query("UPDATE intervento_modulo set data_sopralluogo=DATE(NOW()) WHERE id="+Utility.is_null(i.getId_intervento_modulo()));
            Utility.getIstanza().query("UPDATE intervento set data_fine=NOW() WHERE id="+Utility.is_null(id_intervento));
        }
        if(new_valore.equals(Intervento.id_situazione_sospeso)){
            Utility.getIstanza().query("UPDATE intervento set data_fine=NULL WHERE id="+Utility.is_null(id_intervento));
        }
    }
    
    if(campo_da_modificare.equals("stato"))
        Utility.getIstanza().query("UPDATE intervento_modulo SET stato="+Utility.is_null(new_valore)+" WHERE id_intervento="+Utility.is_null(id_intervento));
        
    if(modificato.equals("")){
        out.print("OK");
    }else{
        response.setStatus(500);
        out.print("Errore durante il salvataggio");
    }
%>
