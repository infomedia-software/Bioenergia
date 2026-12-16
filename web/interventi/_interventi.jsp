<%@page import="gestioneDB.GestioneSoggetto"%>
<%@page import="java.util.Map"%>
<%@page import="java.util.ArrayList"%>
<%@page import="beans.Item"%>
<%@page import="beans.Intervento"%>
<%@page import="beans.Soggetto"%>
<%@page import="gestioneDB.GestioneItems"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Soggetto utente=(Soggetto)session.getAttribute("utente");
    if(utente==null){
        response.sendRedirect(Utility.url+"/index.jsp?errore=Sessione Scaduta");
        return;
    }
    

    String tipologia=Utility.elimina_null(request.getParameter("tipologia")).trim().toUpperCase();
    String query=Utility.elimina_null(request.getParameter("query")).trim();
    String ordinamento=Utility.elimina_null(request.getParameter("ordinamento")).trim();
    String id_contratto=Utility.elimina_null(request.getParameter("id_contratto")).trim();
    if(!tipologia.equals(Intervento.tipologia_sopralluogo))
        tipologia=Intervento.tipologia_ticket;

    if(query.equals(""))
        query=" intervento.stato='1' ";
    
    if(!id_contratto.equals(""))
        query=" intervento.id_contratto="+Utility.is_null(id_contratto)+" AND "+query;
    
    boolean sopralluogo=tipologia.equals(Intervento.tipologia_sopralluogo);
    int pagina=1;

    try{
        pagina=Integer.parseInt(Utility.elimina_null(request.getParameter("pagina")));
    }catch(Exception e){}

    if(pagina<1) pagina=1;

    int offset=(pagina-1)*Utility.righe_pagina;
    int totale_record=0;

    try{
        String sql="SELECT COUNT(*) AS totale FROM intervento WHERE "+query;
        totale_record=Integer.parseInt(Utility.getIstanza().query_select(sql,"totale"));
    }catch(Exception e){
        System.out.println("Errore conteggio interventi: "+e.getMessage());
    }

    int totale_pagine=(int)Math.ceil((double)totale_record/Utility.righe_pagina);
    ArrayList<Intervento> lista_interventi=GestioneIntervento.getIstanza().ricerca_intervento(query,ordinamento,offset);
    Map<String,Soggetto> mappa_utenti=GestioneSoggetto.getIstanza().mappa_utenti("");
%>


<div class="box">
   <div class="interventi-tabella-container">
    <div style="margin:12px 10px;">
    Risultati: <strong><%=totale_record%></strong>
</div>

<div class="interventi-elenco">

    <div class="interventi-intestazione">
        <div>N.</div>
        <div>Cliente</div>
        <div>Indirizzo</div>
        <div>Gestore</div>
        <div>Oggetto</div>
        <div><% if(sopralluogo){%>Tipo<%}%></div>
        <div>Data Programmata</div>
        <div>Tecnici</div>
        <div><% if(false){%>Priorità<%}%></div>
        <div>Situazione</div>
        <div></div>
    </div>

    <%for(Intervento i:lista_interventi){

        String indirizzo=Utility.elimina_null(i.getIndirizzo());
        String comune=Utility.elimina_null(i.getComune());

        if(!comune.equals(""))
            indirizzo+=(indirizzo.equals("")?"":", ")+comune;

        String indirizzo_maps=indirizzo+" "+Utility.elimina_null(i.getCap())+" "+Utility.elimina_null(i.getProvincia())+", Italia";
        String url_maps="https://www.google.com/maps/dir/?api=1&destination="+java.net.URLEncoder.encode(indirizzo_maps,"UTF-8");

        String telefono=Utility.elimina_null(i.getTelefono()).trim();
        String telefono_chiamata=telefono.replaceAll("\\(.*?\\)","").replaceAll("[^0-9+]","");

        String priorita_intervento=Utility.elimina_null(i.getPriorita()).toUpperCase();
        String data_intervento=Utility.elimina_null(i.getData_programmatait());
        String tecnici=Utility.elimina_null(i.getTecnici_nome());
        String sottotipologia=Utility.elimina_null(i.getSottotipologia());
        String url_intervento=Utility.url+"/interventi/intervento.jsp?id_intervento="+i.getId();
    %>

        <div class="intervento-riga">

            <div class="intervento-numero">
                <strong>#<%=i.getId()%></strong>
            </div>

            <div class="intervento-cliente">
                <strong><%=Utility.elimina_null(i.getIntestatario())%></strong>

                <%if(!telefono.equals("")){%>
                    <div class="testo-secondario">
                        <%if(!telefono_chiamata.equals("")){%>
                            <a class="intervento-link" href="tel:<%=telefono_chiamata%>"><i class="fa-solid fa-phone" style="color:#16803d;"></i> <%=telefono%></a>
                        <%}else{%>
                            <%=telefono%>
                        <%}%>
                    </div>
                <%}%>
            </div>

            <div class="intervento-indirizzo">
                <%if(!indirizzo.equals("")){%>
                    <a class="intervento-link" href="<%=url_maps%>" target="_blank" rel="noopener noreferrer"><i class="fa-solid fa-location-dot" style="color:#089ae9;"></i> <%=indirizzo%></a>
                <%}%>
            </div>
            
            <div class="intervento-autore">
                <% if(!i.getId_autore().equals("")){%>
                    <% if(mappa_utenti.get(i.getId_autore())!=null){%>  
                        <%=mappa_utenti.get(i.getId_autore())%>
                    <%}%>
                <%}%>
            </div>

            <div class="intervento-oggetto">
                <strong><%=Utility.elimina_null(i.getTitolo())%></strong>
            </div>

            <div class="intervento-tipo">
                <% if(sopralluogo){%><%=sottotipologia%><%}%>
            </div>

            <div class="intervento-data">
                <i class="fa-regular fa-calendar icona-mobile"></i>
                <%if(!data_intervento.equals("")){%>
                    <%=data_intervento%>
                <%}else{%>
                    <span style="color:#999;">Da programmare</span>
                <%}%>
            </div>

            <div class="intervento-tecnici">
                <i class="fa-solid fa-user-gear icona-mobile"></i>
                <%if(!tecnici.equals("")){%>
                    <%=tecnici%>
                <%}else{%>
                    <span style="color:#999;">Da assegnare</span>
                <%}%>
            </div>

            <div class="intervento-priorita">
                <span class="priorita priorita-<%=priorita_intervento%>"><% if(false){%><%=priorita_intervento%><%}%></span>
            </div>

            <div class="intervento-situazione">
                <span class="situazione" style="background:<%=i.getSituazione_colore()%>;color:#fff;"><%=i.getSituazione_nome()%></span>
            </div>

            <div class="intervento-azioni">

                <%if(!telefono_chiamata.equals("")){%>
                    <a class="intervento-azione azione-chiama solo-mobile" href="tel:<%=telefono_chiamata%>"><i class="fa-solid fa-phone"></i><span>Chiama</span></a>
                <%}%>

                <%if(!indirizzo.equals("")){%>
                    <a class="intervento-azione azione-naviga solo-mobile" href="<%=url_maps%>" target="_blank" rel="noopener noreferrer"><i class="fa-solid fa-location-arrow"></i><span>Naviga</span></a>
                <%}%>

                <a class="intervento-azione azione-apri" href="<%=url_intervento%>"><i class="fa-solid fa-arrow-up-right-from-square"></i><span class="solo-mobile">Apri</span></a>

            </div>

        </div>

    <%}%>

    <%if(lista_interventi.size()==0){%>
        <div class="interventi-vuoto">
            Nessun <%=sopralluogo?"sopralluogo":"ticket"%> trovato
        </div>
    <%}%>

    </div>
</div>
    <%if(totale_pagine>1){%>
    <div class="box" style="text-align:center;margin-top:16px;">
        <%if(pagina>1){%>
            <button type="button" onclick="vai_pagina(<%=pagina-1%>)"><i class="fa-solid fa-chevron-left"></i> Precedente</button>
        <%}%>
        <span style="margin:0 12px;">
            Pagina <strong><%=pagina%></strong> di <strong><%=totale_pagine%></strong>
        </span>
        <%if(pagina<totale_pagine){%>
            <button type="button" onclick="vai_pagina(<%=pagina+1%>)">Successiva <i class="fa-solid fa-chevron-right"></i></button>
        <%}%>
    </div>
    <%}%>
</div>