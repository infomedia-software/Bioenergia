<%@page import="utility.Mail"%>
<%@page import="java.util.ArrayList"%>
<%@page import="beans.Documento"%>
<%@page import="gestioneDB.GestioneDocumento"%>
<%@page import="beans.Intervento"%>
<%@page import="beans.Soggetto"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/plain" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%
    request.setCharacterEncoding("UTF-8");
    Soggetto utente=(Soggetto)session.getAttribute("utente");
    String id_autore="";
    if(utente!=null){
        id_autore=utente.getId();
    }
    String tipologia=Utility.elimina_null(request.getParameter("tipologia")).trim().toUpperCase();
    String sottotipologia=Utility.elimina_null(request.getParameter("sottotipologia")).trim().toUpperCase();
    String id_soggetto=Utility.elimina_null(request.getParameter("id_soggetto")).trim();
    String titolo=Utility.elimina_null(request.getParameter("titolo")).trim();
    String descrizione=Utility.elimina_null(request.getParameter("descrizione")).trim();
    String intestatario=Utility.elimina_null(request.getParameter("intestatario")).trim();
    String referente=Utility.elimina_null(request.getParameter("referente")).trim();
    String indirizzo=Utility.elimina_null(request.getParameter("indirizzo")).trim();
    String cap=Utility.elimina_null(request.getParameter("cap")).trim();
    String comune=Utility.elimina_null(request.getParameter("comune")).trim();
    String provincia=Utility.elimina_null(request.getParameter("provincia")).trim();
    String telefono=Utility.elimina_null(request.getParameter("telefono")).trim();
    String cellulare=Utility.elimina_null(request.getParameter("cellulare")).trim();
    String email=Utility.elimina_null(request.getParameter("email")).trim();
    String data_programmata=Utility.elimina_null(request.getParameter("data_programmata")).trim();
    String priorita=Utility.elimina_null(request.getParameter("priorita")).trim().toUpperCase();
    String id_contratto=Utility.elimina_null(request.getParameter("id_contratto")).trim();
    
    // Verifica tipologia
    if(!tipologia.equals(Intervento.tipologia_ticket) && !tipologia.equals(Intervento.tipologia_sopralluogo)){
        response.setStatus(400);
        out.print("ERRORE: Tipologia non valida");
        return;
    }

    // Priorità predefinita
    if(!priorita.equals("BASSA") && !priorita.equals("NORMALE") && !priorita.equals("ALTA") && !priorita.equals("URGENTE")){
        priorita="NORMALE";
    }

    // Conversione data HTML datetime-local nel formato MySQL
    if(!data_programmata.equals("")){
        data_programmata=data_programmata.replace("T"," ");
        if(data_programmata.length()==16)
            data_programmata+=":00";
    }
    
    if(!id_contratto.equals("")){
        Documento c=GestioneDocumento.getIstanza().get_documento(id_contratto);
        id_soggetto=c.getId_soggetto()+"";
        if(c.getCliente_privato_azienda().equals("azienda")){
            intestatario=c.getCliente_ragione_sociale();
        }else{
            intestatario=c.getCliente_cognome()+" "+c.getCliente_nome();
        }
        indirizzo=c.getCliente_indirizzo();
        cap=c.getCliente_cap();
        comune=c.getCliente_comune();
        provincia=c.getCliente_provincia();
        telefono=c.getCliente_telefono();
        cellulare=c.getCliente_cellulare();
        email=c.getCliente_email();
        titolo=tipologia+" per "+c.toString();
    }
    
    // Verifica campi obbligatori
    if(titolo.equals("") || intestatario.equals("") || indirizzo.equals("") || comune.equals("")){
        response.setStatus(400);
        out.print("ERRORE: Compilare tutti i campi obbligatori");
        return;
    }
  
    // Se il cliente non è stato selezionato dall'anagrafica
    if(id_soggetto.equals("") || id_soggetto.equals("0")){
        String condizioni="";
        if(!email.equals("")){
            condizioni+="LOWER(TRIM(email))="+Utility.is_null(email.toLowerCase())+" OR ";
        }

        if(!cellulare.equals("")){
            condizioni+="REPLACE(REPLACE(REPLACE(cellulare,' ',''),'-',''),'.','')="+Utility.is_null(cellulare.replace(" ","").replace("-","").replace(".",""))+" OR ";
            condizioni+="REPLACE(REPLACE(REPLACE(telefono,' ',''),'-',''),'.','')="+Utility.is_null(cellulare.replace(" ","").replace("-","").replace(".",""))+" OR ";
        }

        if(!telefono.equals("")){
            condizioni+="REPLACE(REPLACE(REPLACE(telefono,' ',''),'-',''),'.','')="+Utility.is_null(telefono.replace(" ","").replace("-","").replace(".",""))+" OR ";
            condizioni+="REPLACE(REPLACE(REPLACE(cellulare,' ',''),'-',''),'.','')="+Utility.is_null(telefono.replace(" ","").replace("-","").replace(".",""))+" OR ";
        }

        // Ricerca cliente esistente
        if(!condizioni.equals("")){
            condizioni=condizioni.substring(0,condizioni.length()-4);
            String query="SELECT id FROM soggetto WHERE ("+condizioni+") AND tipologia='CLIENTE' ORDER BY id DESC LIMIT 1";
            id_soggetto=Utility.elimina_null(Utility.getIstanza().query_select(query,"id"));
        }

        // Cliente non trovato: creazione nuova anagrafica
        if(id_soggetto.equals("") || id_soggetto.equals("0")){
            String query="INSERT INTO soggetto (tipologia,privato_azienda,ragione_sociale,cognome,indirizzo,cap,comune,provincia,telefono,cellulare,email,stato) VALUES ("
                +Utility.is_null("CLIENTE")+","
                +Utility.is_null("privato")+","
                +Utility.is_null(intestatario)+","
                +Utility.is_null(intestatario)+","
                +Utility.is_null(indirizzo)+","
                +Utility.is_null(cap)+","
                +Utility.is_null(comune)+","
                +Utility.is_null(provincia)+","
                +Utility.is_null(telefono)+","
                +Utility.is_null(cellulare)+","
                +Utility.is_null(email)+","
                +Utility.is_null("1")+")";
            id_soggetto=Utility.getIstanza().query_insert(query);
        }

        if(id_soggetto==null || id_soggetto.equals("") || id_soggetto.equals("0")){
            response.setStatus(500);
            out.print("ERRORE: Impossibile recuperare o creare il cliente");
            return;
        }
    }


    // Creazione Bean
    Intervento i=new Intervento();
    i.setId_situazione(Intervento.id_situazione_iniziale);
    i.setTipologia(tipologia);
    i.setSottotipologia(sottotipologia);
    i.setId_soggetto(id_soggetto);
    i.setId_contratto(id_contratto);
    i.setId_autore(id_autore);
    i.setTitolo(titolo);
    i.setDescrizione(descrizione);
    i.setIntestatario(intestatario);
    i.setReferente(referente);
    i.setIndirizzo(indirizzo);
    i.setCap(cap);
    i.setComune(comune);
    i.setProvincia(provincia);
    i.setTelefono(telefono);
    i.setCellulare(cellulare);
    i.setEmail(email);
    i.setData_programmata(data_programmata);
    i.setPriorita(priorita);

    // Creazione intervento
    String id_intervento=GestioneIntervento.getIstanza().nuovo_intervento(i);
    
    // Creazione modulo intervento in base alla sottotipologia
    GestioneIntervento.getIstanza().crea_intervento_modulo(id_intervento, sottotipologia);

    if(id_intervento!=null && !id_intervento.trim().equals("") && id_intervento.matches("\\d+")){
        out.print(id_intervento);
    }else{
        response.setStatus(500);
        out.print("ERRORE: Impossibile creare l'intervento");
    }
    
    // Se ticket è aperto da cliente, inviamo mail di notifica a bioenergia
    if(utente==null){
        ArrayList<String> destinatari=new ArrayList<String>();
        ArrayList<String> cc=new ArrayList<String>();
        ArrayList<String> ccn=new ArrayList<String>();
        ArrayList<String> allegati=new ArrayList<String>();

        destinatari.add("assistenza@bioenergia.srl");
        //destinatari.add("assistenza@gestendo.it");


        String oggetto_mail="Bioenergia - Nuovo ticket di assistenza n. "+id_intervento;
        String testo_mail="<h2>Nuovo ticket di assistenza</h2>"
            +"<p>Un cliente ha aperto una nuova richiesta di assistenza tramite il portale Bioenergia.</p>"
            +"<p><strong>Numero ticket:</strong> #"+id_intervento+"<br>"
            +"<strong>Cliente:</strong> "+intestatario+"<br>"
            +"<strong>Telefono:</strong> "+telefono+"<br>"
            +"<strong>Cellulare:</strong> "+cellulare+"<br>"
            +"<strong>E-mail:</strong> "+email+"<br>"
            +"<strong>Oggetto:</strong> "+titolo+"</p>"
            +"<p><strong>Descrizione della richiesta:</strong><br>"+descrizione+"</p>"
            +"<p>Accedere al gestionale Bioenergia per prendere in carico la richiesta, assegnare un tecnico e aggiornare lo stato di avanzamento del ticket.</p>"
            +"<hr>"
            +"<p style='font-size:11px;color:#999;'>Notifica automatica generata dal sistema di gestione ticket Bioenergia. Si prega di non rispondere a questa e-mail.</p>";

        Mail.invia_mail_completo(destinatari, cc, ccn, oggetto_mail, testo_mail, allegati);
    }
%>
