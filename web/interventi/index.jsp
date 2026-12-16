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
    boolean amministratore=utente.is_amministratore() || utente.is_gestore();

    String tipologia=Utility.elimina_null(request.getParameter("tipologia")).trim().toUpperCase();

    if(!tipologia.equals(Intervento.tipologia_sopralluogo))
        tipologia=Intervento.tipologia_ticket;

    boolean sopralluogo=tipologia.equals(Intervento.tipologia_sopralluogo);

    String titolo_pagina=sopralluogo?"Sopralluoghi":"Ticket";
    String titolo_singolo=sopralluogo?"Sopralluogo":"Ticket";

    String cerca=Utility.elimina_null(request.getParameter("cerca")).trim();
    String id_situazione=Utility.elimina_null(request.getParameter("id_situazione")).trim();
    String sottotipologia=Utility.elimina_null(request.getParameter("sottotipologia")).trim();
    String priorita=Utility.elimina_null(request.getParameter("priorita")).trim();
    String id_tecnico=Utility.elimina_null(request.getParameter("id_tecnico")).trim();
    String id_autore=Utility.elimina_null(request.getParameter("id_autore")).trim();
    String data_programmata_da=Utility.elimina_null(request.getParameter("data_programmata_da")).trim();
    String data_programmata_a=Utility.elimina_null(request.getParameter("data_programmata_a")).trim();
    
    String data_creazione_da=Utility.elimina_null(request.getParameter("data_creazione_da")).trim();
    String data_creazione_a=Utility.elimina_null(request.getParameter("data_creazione_a")).trim();
    
    String data_inizio_da=Utility.elimina_null(request.getParameter("data_inizio_da")).trim();
    String data_inizio_a=Utility.elimina_null(request.getParameter("data_inizio_a")).trim();
    String ordinamento=Utility.elimina_null(request.getParameter("ordinamento")).trim();

    if(!id_situazione.matches("\\d+")) id_situazione="";
    if(!id_tecnico.matches("\\d+")) id_tecnico="";

    if(!sottotipologia.equals(Intervento.sottotipologia_elettrico) && !sottotipologia.equals(Intervento.sottotipologia_idraulico) && !sottotipologia.equals(Intervento.sottotipologia_clima))
        sottotipologia="";

    if(!priorita.equals("BASSA") && !priorita.equals("NORMALE") && !priorita.equals("ALTA") && !priorita.equals("URGENTE"))
        priorita="";

    int pagina=1;

    try{
        pagina=Integer.parseInt(Utility.elimina_null(request.getParameter("pagina")));
    }catch(Exception e){}

    if(pagina<1) pagina=1;


    // =========================================================
    // QUERY DI RICERCA
    // =========================================================

    String query="intervento.tipologia="+Utility.is_null(tipologia);

    // I tecnici visualizzano esclusivamente gli interventi assegnati
    if(!amministratore){
        query+=" AND EXISTS (SELECT 1 FROM intervento_tecnico AS it_filtro WHERE it_filtro.id_intervento=intervento.id AND it_filtro.id_tecnico="+Utility.is_null(utente.getId())+")";
    }

    if(!cerca.equals("")){
        String valore=cerca.replace("'","''");
        query+=" AND (intervento.intestatario LIKE '%"+valore+"%' OR intervento.titolo LIKE '%"+valore+"%' OR intervento.descrizione LIKE '%"+valore+"%' OR intervento.indirizzo LIKE '%"+valore+"%' OR intervento.comune LIKE '%"+valore+"%' OR intervento.telefono LIKE '%"+valore+"%' OR intervento.email LIKE '%"+valore+"%' OR CAST(intervento.id AS CHAR) LIKE '%"+valore+"%')";
    }

    if(!id_situazione.equals(""))
        query+=" AND intervento.id_situazione="+id_situazione;

    if(!sottotipologia.equals(""))
        query+=" AND intervento.sottotipologia="+Utility.is_null(sottotipologia);

    if(!priorita.equals(""))
        query+=" AND intervento.priorita="+Utility.is_null(priorita);

    if(!id_tecnico.equals(""))
        query+=" AND EXISTS (SELECT 1 FROM intervento_tecnico AS it_ricerca WHERE it_ricerca.id_intervento=intervento.id AND it_ricerca.id_tecnico="+id_tecnico+")";

    if(!id_autore.equals(""))
        query+=" AND intervento.id_autore="+Utility.is_null(id_autore);
    
    // Filtro data programmata
    if(!data_programmata_da.equals(""))
        query+=" AND DATE(data_programmata)>='"+data_programmata_da+"'";

    if(!data_programmata_a.equals(""))
        query+=" AND DATE(data_programmata)<='"+data_programmata_a+"'";

    // Filtro data creazione
    if(!data_creazione_da.equals(""))
        query+=" AND DATE(data_creazione)>='"+data_creazione_da+"'";

    if(!data_creazione_a.equals(""))
        query+=" AND DATE(data_creazione)<='"+data_creazione_a+"'";

    // Filtro data inizio
    if(!data_inizio_da.equals(""))
        query+=" AND DATE(data_inizio)>='"+data_inizio_da+"'";

    if(!data_inizio_a.equals(""))
        query+=" AND DATE(data_inizio)<='"+data_inizio_a+"'";
    
    if(utente.is_tecnico() && id_situazione.equals("")){
        query+=" AND intervento.id_situazione!="+Utility.is_null(Intervento.id_situazione_fine_lavoro);
    }

    
    if(ordinamento.equals("")){
        ordinamento="intervento.id DESC";
        if(utente.is_tecnico())
            ordinamento="intervento.data_programmata IS NULL ASC, intervento.data_programmata ASC, intervento.id ASC";
    }

    Map<String,Item> mappa_situazioni=GestioneItems.getIstanza().mappa("intervento","id_situazione");
    boolean filtri_aperti=!id_situazione.equals("") || !sottotipologia.equals("") || !priorita.equals("") || !id_tecnico.equals("") || !data_programmata_da.equals("") || !data_programmata_a.equals("") || !data_creazione_da.equals("") || !data_creazione_a.equals("") || !data_inizio_da.equals("") || !data_inizio_a.equals("");
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title><%=titolo_pagina%> | <%=Utility.nome_software%></title>

    <jsp:include page="../_importazioni.jsp"></jsp:include>

    <script type="text/javascript">

        function vai_pagina(pagina){
            mostra_loader("Caricamento...");
            $("#pagina").val(pagina);
            $("#form_ricerca").submit();
        }

        function mostra_filtri_avanzati(){
            $("#filtri_avanzati").slideToggle(150);
        }

        function azzera_ricerca(){
            mostra_loader("Caricamento...");
            window.location="<%=Utility.url%>/interventi/index.jsp?tipologia=<%=tipologia%>";
        }


    </script>
</head>

<body>
<div id="container">

    <jsp:include page="../_menu.jsp"></jsp:include>

    <div id="content">
        <h1><%=titolo_pagina%></h1>
        <div class="box">
            <form id="form_ricerca" method="get" action="index.jsp" onsubmit="mostra_loader('Ricerca in corso...')">
                <input type="hidden" id="tipologia" name="tipologia" value="<%=tipologia%>">
                <input type="hidden" id="pagina" name="pagina" value="1">
                <div class="ricerca-principale">
                    <input type="text" name="cerca" value="<%=cerca.replace("&","&amp;").replace("\"","&quot;").replace("<","&lt;")%>" placeholder="Cerca per cliente, indirizzo, numero, telefono..." style="flex:1;">
                    
                    <button type="submit"><i class="fa-solid fa-magnifying-glass"></i>Cerca</button>
                    <button type="button" class="arancio" onclick="mostra_filtri_avanzati()"><i class="fa-solid fa-sliders"></i>Filtri</button>
                    <button type="button" class="rosso" onclick="azzera_ricerca()"><i class="fa-solid fa-rotate-left"></i>Azzera</button>

                    <%if(amministratore){%>
                        <button type="button" class="verde" onclick="location.href='<%=Utility.url%>/interventi/aggiungi_intervento.jsp?tipologia=<%=tipologia%>'">
                            <i class="fa-solid fa-plus"></i>
                            Nuovo <%=titolo_singolo%>
                        </button>
                    <%}%>

                </div>
                    <div id="filtri_avanzati" style="display:<%=filtri_aperti?"block":"none"%>;margin-top:18px;padding-top:15px;border-top:1px solid #eee;">
                    <div class="interventi-filtri">
                        <% if(sopralluogo){%>
                        <div class="filtro">
                            <label>Tipologia sopralluogo</label>
                            <select name="sottotipologia">
                                <option value="">Tutte</option>
                                <option value="ELETTRICO" <%=sottotipologia.equals("ELETTRICO")?"selected":""%>>Elettrico</option>
                                <option value="IDRAULICO" <%=sottotipologia.equals("IDRAULICO")?"selected":""%>>Idraulico</option>
                            </select>
                        </div>
                        <%}%>

                        <div class="filtro">
                            <label>Situazione</label>
                            <select name="id_situazione">
                                <option value="">Tutte</option>
                                <%if(mappa_situazioni!=null){
                                    for(Item item:mappa_situazioni.values()){%>
                                        <option value="<%=item.getId()%>" <%=id_situazione.equals(String.valueOf(item.getId()))?"selected":""%>><%=item.getValore()%></option>
                                    <%}
                                }%>
                            </select>
                        </div>
                        <% if(false){%>
                        <div class="filtro">
                            <label>Priorità</label>
                            <select name="priorita">
                                <option value="">Tutte</option>
                                <option value="BASSA" <%=priorita.equals("BASSA")?"selected":""%>>Bassa</option>
                                <option value="NORMALE" <%=priorita.equals("NORMALE")?"selected":""%>>Normale</option>
                                <option value="ALTA" <%=priorita.equals("ALTA")?"selected":""%>>Alta</option>
                                <option value="URGENTE" <%=priorita.equals("URGENTE")?"selected":""%>>Urgente</option>
                            </select>
                        </div>
                        <%}%>
                        <%if(amministratore){%>
                            <div class="filtro">
                                <label>Gestore</label>
                                <select name="id_autore">
                                    <option value=""></option>
                                    <% for(Soggetto u:GestioneSoggetto.getIstanza().ricerca_soggetto(" tipologia='UTENTE' and (ruolo='AMMINISTRATORE' OR ruolo='GESTORE_SOPRALLUOGHI') ", "", -1)){%>
                                        <option value="<%=u.getId()%>" <%=Utility.selected_se_uguali(u.getId(), id_autore)%>><%=u.getCognome()%> <%=u.getNome()%></option>
                                    <%}%>
                                </select>
                            </div>
                        
                            <div class="filtro">
                                <label>Tecnico</label>
                                <select name="id_tecnico">
                                    <option value="">Seleziona tecnico</option>
                                    <% for(Soggetto t:GestioneSoggetto.getIstanza().tecnici("")){%>
                                        <option value="<%=t.getId()%>" <%=Utility.selected_se_uguali(t.getId(), id_tecnico)%> ><%=t.getCognome()%> <%=t.getNome()%></option>
                                    <%}%>
                                </select>
                            </div>
                        <%}%>
                        <div class="filtro">
                            <label>Data Programmata (da/a)</label>
                            <input type="date" name="data_programmata_da" value="<%=data_programmata_da%>" style="width: fit-content; float: left;">
                            <input type="date" name="data_programmata_a" value="<%=data_programmata_a%>" style="width: fit-content; float: left;">
                        </div>

                        <div class="filtro">
                            <label>Data Creazione (da/a)</label>
                            <input type="date" name="data_creazione_da" value="<%=data_creazione_da%>" style="width: fit-content; float: left;">
                            <input type="date" name="data_creazione_a" value="<%=data_creazione_a%>" style="width: fit-content; float: left;">
                        </div>

                        <div class="filtro">
                            <label>Data Inizio (da/a)</label>
                            <input type="date" name="data_inizio_da" value="<%=data_inizio_da%>" style="width: fit-content; float: left;">
                            <input type="date" name="data_inizio_a" value="<%=data_inizio_a%>" style="width: fit-content; float: left;">
                        </div>
                        
                       <div class="filtro">
                            <label>Ordina per</label>
                            <select name="ordinamento">
                                <option value="intervento.id DESC" <%="intervento.id DESC".equals(ordinamento)?"selected":""%>>Dal più recente</option>
                                <option value="intervento.id ASC" <%="intervento.id ASC".equals(ordinamento)?"selected":""%>>Dal meno recente</option>
                                <option value="intervento.data_creazione DESC" <%="intervento.data_creazione DESC".equals(ordinamento)?"selected":""%>>Data Creazione - Più recenti</option>
                                <option value="intervento.data_creazione ASC" <%="intervento.data_creazione ASC".equals(ordinamento)?"selected":""%>>Data Creazione - Meno recenti</option>
                                <option value="intervento.data_programmata ASC" <%="intervento.data_programmata ASC".equals(ordinamento)?"selected":""%>>Data Programmata - Crescente</option>
                                <option value="intervento.data_programmata DESC" <%="intervento.data_programmata DESC".equals(ordinamento)?"selected":""%>>Data Programmata - Decrescente</option>
                                <option value="intervento.data_inizio ASC" <%="intervento.data_inizio ASC".equals(ordinamento)?"selected":""%>>Data Inizio - Crescente</option>
                                <option value="intervento.data_inizio DESC" <%="intervento.data_inizio DESC".equals(ordinamento)?"selected":""%>>Data Inizio - Decrescente</option>
                                <option value="intervento.intestatario ASC" <%="intervento.intestatario ASC".equals(ordinamento)?"selected":""%>>Cliente - A/Z</option>
                                <option value="intervento.intestatario DESC" <%="intervento.intestatario DESC".equals(ordinamento)?"selected":""%>>Cliente - Z/A</option>
                            </select>
                        </div>
                        
                        <div class="filtro filtro-azioni">
                            <button type="submit"><i class="fa-solid fa-magnifying-glass"></i> Applica filtri</button>
                        </div>
                    </div>
                </div>
            </form>
            <jsp:include page="_interventi.jsp">
                <jsp:param name="tipologia" value="<%=tipologia%>"></jsp:param>
                <jsp:param name="query" value="<%=query%>"></jsp:param>
                <jsp:param name="ordinamento" value="<%=ordinamento%>"></jsp:param>
            </jsp:include>            
        </div>
    </div>
</div>
</body>
</html>
