<%@page import="beans.InterventoModulo"%>
<%@page import="beans.Intervento"%>
<%@page import="beans.Soggetto"%>
<%@page import="gestioneDB.GestioneItems"%>
<%@page import="java.util.Map"%>
<%@page import="beans.Item"%>
<%@page import="utility.Utility"%>
<% 
    Soggetto utente=(Soggetto)session.getAttribute("utente");
    if(utente==null){
        response.sendRedirect(Utility.url+"/index.jsp?errore=Sessione Scaduta");
        return;
    }
    Map<String,Item> mappa_situazioni=GestioneItems.getIstanza().mappa("intervento","id_situazione"); 
    Intervento i=(Intervento)request.getAttribute("intervento");
    InterventoModulo m=(InterventoModulo)request.getAttribute("modulo");
    String data_inizio=Utility.elimina_null(i.getData_inizio());
    String data_fine=Utility.elimina_null(i.getData_fine());
    String id_intervento=i.getId();
    if(data_inizio.length()>=16) data_inizio=data_inizio.substring(0,16).replace(" ","T");
    if(data_fine.length()>=16) data_fine=data_fine.substring(0,16).replace(" ","T");
%>


<table>
    <% if(false){%>
    <tr>
        <td>
            <label>Priorità</label>
            <select id="priorita" onchange="modifica_intervento(this);" style="width:100%;" <% if(utente.is_tecnico()){%>class="pointer_events_none"<%}%>>
                <option value="BASSA" <%="BASSA".equals(i.getPriorita())?"selected":""%>>Bassa</option>
                <option value="NORMALE" <%="NORMALE".equals(i.getPriorita())?"selected":""%>>Normale</option>
                <option value="ALTA" <%="ALTA".equals(i.getPriorita())?"selected":""%>>Alta</option>
                <option value="URGENTE" <%="URGENTE".equals(i.getPriorita())?"selected":""%>>Urgente</option>
            </select>
        </td>
    </tr>
    <%}%>
    <tr>
        <td>
            <label>Oggetto <span class="campo-obbligatorio">*</span></label>
            <input type="text" id="titolo" <% if(utente.is_tecnico()){%>class="pointer_events_none"<%}%> maxlength="255" value="<%=Utility.elimina_null(i.getTitolo())%>" onchange="modifica_intervento(this);" required>
        </td>
    </tr>

    <tr>
        <td>
            <label>Descrizione</label>
            <textarea id="descrizione" <% if(utente.is_tecnico()){%>class="pointer_events_none"<%}%> onchange="modifica_intervento(this);"><%=Utility.elimina_null(Utility.standardizza_testo_textarea(i.getDescrizione()))%></textarea>
        </td>
    </tr>

    <tr class="no_mobile">
        <td>
            <label>Situazione</label>
            <input type="hidden" id="id_situazione" value="<%=i.getId_situazione()%>">
            
            <div class="situazioni-intervento">

                <%if(!utente.is_tecnico()){%>
                    <!--button type="button" class="situazione-btn <%=i.getId_situazione().equals("")?"selezionato":""%>" style="--colore-situazione:#777777;" onclick="seleziona_situazione_intervento(this,'','<%=i.getId()%>')">Bozza</button-->
                <%}%>

                <%if(mappa_situazioni!=null){

                    boolean lavoro_iniziato=!Utility.elimina_null(i.getData_inizio()).trim().equals("");
                    boolean lavoro_terminato=!Utility.elimina_null(i.getData_fine()).trim().equals("");

                    for(Item item:mappa_situazioni.values()){

                        String id_situazione=String.valueOf(item.getId());
                        boolean selezionato=id_situazione.equals(i.getId_situazione());
                        if(utente.is_tecnico()){
                            if(item.is_bloccato())
                                continue;

                            // Inizio lavoro: solo se non ancora iniziato
                            if(id_situazione.equals(Intervento.id_situazione_inizio_lavoro) && lavoro_iniziato)
                                continue;

                            // Sospeso: solo se iniziato e non terminato
                            if(id_situazione.equals(Intervento.id_situazione_sospeso) && (!lavoro_iniziato || lavoro_terminato))
                                continue;

                            // Fine lavoro: solo se già iniziato
                            if(id_situazione.equals(Intervento.id_situazione_fine_lavoro) && !lavoro_iniziato)
                                continue;
                        }%>
                        <button type="button" class="situazione-btn <%=selezionato?"selezionato":""%>" style="--colore-situazione:<%=item.getColore()%>;" onclick="seleziona_situazione_intervento(this,'<%=item.getId()%>','<%=i.getId()%>')"><%=item.getValore()%></button>
                    <%}%>
                <%}%>
            </div>
        </td>
    </tr>
</table>
<div class="height-10"></div>
<div class="modulo-griglia">
        <div class="modulo-campo">
            <label>Data Lavoro</label>
            <input type="date" id="data_sopralluogo" value="<%=m.getData_sopralluogo()%>" onblur="modifica_intervento_modulo(this)">
        </div>
        <div class="modulo-campo"></div>

        <div class="modulo-campo">
            <label>Orario Inizio Lavoro</label>
            <input type="time" id="data_inizio_ora" value="<%=data_inizio.length()>=16?data_inizio.substring(11,16):""%>" onchange="modifica_data_ora_intervento('data_inizio');">
        </div>

        <div class="modulo-campo">
            <label>Orario Fine Lavoro</label>
            <input type="time" id="data_fine_ora" value="<%=data_fine.length()>=16?data_fine.substring(11,16):""%>" onchange="modifica_data_ora_intervento('data_fine');">
        </div>

        <input type="hidden" id="data_inizio">
        <input type="hidden" id="data_fine">
    </td>
</div>

<div class="height-10"></div>
                
<div class="row">
    <div class="col_50 float-left">
        <div class="box intervento-form">
            <h2>Lavorazione</h2>
            <table>
                <tr>
                    <td>
                        <label>Lavorazione</label>
                        <textarea id="lavorazione" onchange="function_modifica_intervento('<%=id_intervento%>','lavorazione',this.value,'')" style="min-height:130px;" placeholder="Descrizione delle attività eseguite..."><%=Utility.elimina_null(i.getLavorazione())%></textarea>
                    </td>
                </tr>
                <tr>
                    <td>
                        <label>Note interne</label>
                        <textarea id="note_interne" class="no_controllo" onchange="function_modifica_intervento('<%=id_intervento%>','note_interne',this.value,'')" style="min-height:110px;" placeholder="Note riservate agli operatori..."><%=Utility.elimina_null(i.getNote_interne())%></textarea>
                    </td>
                </tr>
                <% if(!utente.is_tecnico()){%>
                <tr>
                    <td>
                        <label>Note per il cliente</label>
                        <textarea id="note" class="no_controllo" onchange="function_modifica_intervento('<%=id_intervento%>','note',this.value,'')" style="min-height:110px;" placeholder="Note e comunicazioni per il cliente..."><%=Utility.elimina_null(i.getNote())%></textarea>
                    </td>
                </tr>
                <%}%>
            </table>
        </div>
    </div>
    <div class="col_50 float-left">
         <!-- ALLEGATI -->
        <div class="box intervento-form">
        <h2>Allegati</h2>
            <%String queryallegati=" allegati.rif='INTERVENTO' AND allegati.idrif="+Utility.is_null(id_intervento)+" AND allegati.stato='1' ORDER BY allegati.id DESC";%>
            <jsp:include page="../_allegati.jsp">
                <jsp:param name="query" value="<%=queryallegati%>"></jsp:param>
                <jsp:param name="id_rif" value="<%=id_intervento%>"></jsp:param>
                <jsp:param name="rif" value="INTERVENTO"></jsp:param>
            </jsp:include>

            <div class="height-10"></div>
            <jsp:include page="../_nuovo_allegato.jsp">
                <jsp:param name="idrif" value="<%=id_intervento%>"></jsp:param>
                <jsp:param name="rif" value="INTERVENTO"></jsp:param>
            </jsp:include>
        </div>
    </div>
</div>
