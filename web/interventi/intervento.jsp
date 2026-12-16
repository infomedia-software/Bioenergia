<%@page import="beans.InterventoModulo"%>
<%@page import="gestioneDB.GestioneSoggetto"%>
<%@page import="beans.InterventoTecnico"%>
<%@page import="java.util.ArrayList"%>
<%@page import="beans.Intervento"%>
<%@page import="beans.Soggetto"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%@page import="java.util.Map"%>
<%@page import="beans.Item"%>
<%@page import="gestioneDB.GestioneItems"%>
<%
    Soggetto utente=(Soggetto)session.getAttribute("utente");
    if(utente==null){
        response.sendRedirect(Utility.url+"/index.jsp?errore=Sessione Scaduta");
        return;
    }
    
    String id_intervento=Utility.elimina_null(request.getParameter("id_intervento"));
    if(!id_intervento.matches("\\d+")){
        response.sendError(400,"ID intervento non valido");
        return;
    }

    Intervento i=GestioneIntervento.getIstanza().get_intervento(id_intervento);
    if(i==null || i.getId()==null || i.getId().equals("")){
        response.sendError(404,"Intervento non trovato");
        return;
    }
    
    if(utente.is_tecnico()){
        response.sendRedirect(Utility.url+"/interventi/intervento_modulo.jsp?id_intervento_modulo="+i.getId_intervento_modulo());
        return;
    }
    InterventoModulo m=GestioneIntervento.getIstanza().get_intervento_modulo(i.getId_intervento_modulo());
    String tipologia=Utility.elimina_null(i.getTipologia());
    String data_programmata=Utility.elimina_null(i.getData_programmata());
    String data_inizio=Utility.elimina_null(i.getData_inizio());
    String data_fine=Utility.elimina_null(i.getData_fine());

    if(data_programmata.length()>=16) data_programmata=data_programmata.substring(0,16).replace(" ","T");
    if(data_inizio.length()>=16) data_inizio=data_inizio.substring(0,16).replace(" ","T");
    if(data_fine.length()>=16) data_fine=data_fine.substring(0,16).replace(" ","T");
    
    ArrayList<InterventoTecnico> tecnici_assegnati=GestioneIntervento.getIstanza().get_tecnici_intervento(id_intervento);
    String id_tecnici_assegnati=Utility.getIstanza().query_select("SELECT COALESCE(GROUP_CONCAT(id_tecnico),'') AS id_tecnici_assegnati FROM intervento_tecnico WHERE id_intervento="+id_intervento+"  ", "id_tecnici_assegnati");
    request.setAttribute("intervento",i);
    request.setAttribute("modulo",m);
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title><%=i.toString()%></title>
    <jsp:include page="../_importazioni.jsp"></jsp:include>
    <script>
        
        $(function(){
            <% if(i.getSottotipologia().equals("")){%>
                $("#sottotipologia").focus();
            <%}%>
        })
        
        function aggiorna_intervento(){
            location.reload();
        }
        
        function modifica_intervento(campo){
            var nome=campo.id;
            var valore=$(campo).val();
            var refresh=campo.getAttribute("refresh");
            if(nome=="stato" && valore=="-1"){
                mostra_loader("Operazione in corso...");
                if(!confirm("Sei sicuro di voler cancellare?")){
                    nascondi_loader();
                    return;
                }
            }
            if(refresh=="si")
                mostra_loader("Operazione in corso...");
            $(campo).removeClass("campo-salvato campo-errore");
            $.ajax({
                type:"POST",
                url:"<%=Utility.url%>/interventi/__modifica_intervento.jsp",
                data:{
                    id_intervento:"<%=id_intervento%>",
                    campo_da_modificare:nome,
                    new_valore:valore
                },
                dataType:"text",
                success:function(risposta){
                    risposta=$.trim(risposta);
                    if(risposta==="OK"){
                        if(nome=="stato" && valore=="-1"){
                            location.href="<%=Utility.url%>/interventi/index.jsp?tipologia=<%=i.getTipologia()%>";
                            return;
                        }
                        if(refresh=="si"){
                            location.reload();
                            return;
                        }
                        $(campo).addClass("campo-salvato");
                        setTimeout(function(){$(campo).removeClass("campo-salvato");},1200);
                    }else{
                        $(campo).addClass("campo-errore");
                        alert("Errore durante il salvataggio: "+risposta);
                    }
                },
                error:function(xhr){
                    $(campo).addClass("campo-errore");
                    alert("Errore durante il salvataggio: "+(xhr.responseText || "Errore di comunicazione"));
                }
            });
        }
        
        function modifica_data_ora_intervento(campo){
            var data=$("#"+campo+"_data").val();
            var ora=$("#"+campo+"_ora").val();

            // Se la data è vuota, cancella anche l'ora
            if(data===""){
                $("#"+campo+"_ora").val("");
                ora="";
            }

            // Se viene scelta la data senza ora, imposta 09:00
            if(data!=="" && ora===""){
                ora="09:00";
                $("#"+campo+"_ora").val(ora);
            }

            var valore=data!==""?data+"T"+ora:"";

            // Campo virtuale compatibile con modifica_intervento(this)
            var elemento=document.createElement("input");
            elemento.id=campo;
            elemento.value=valore;

            modifica_intervento(elemento);
        }
        
        function assegna_tecnico(){
            var id_tecnico=$("#id_tecnico").val();
            if(!id_tecnico){
                alert("Selezionare un tecnico");
                return;
            }
            mostra_loader("Assegnazione tecnico...");
            $.ajax({
                type:"POST",
                url:"<%=Utility.url%>/interventi/__gestione_tecnico.jsp",
                data:{
                    id_intervento:"<%=id_intervento%>",
                    id_tecnico:id_tecnico,
                    operazione:"assegna"
                },
                dataType:"text",
                success:function(risposta){
                    if($.trim(risposta)==="OK"){
                        location.reload();
                    }else{
                        nascondi_loader();
                        alert("Errore: "+risposta);
                    }
                },
                error:function(xhr){
                    nascondi_loader();
                    alert("Errore: "+(xhr.responseText || "Errore di comunicazione"));
                }
            });
        }

        function rimuovi_tecnico(id_tecnico){

            if(!confirm("Vuoi rimuovere questo tecnico dall'intervento?"))
                return;

            mostra_loader("Rimozione tecnico...");

            $.ajax({
                type:"POST",
                url:"<%=Utility.url%>/interventi/__gestione_tecnico.jsp",
                data:{id_intervento:"<%=id_intervento%>",id_tecnico:id_tecnico,operazione:"rimuovi"},
                dataType:"text",
                success:function(risposta){
                    if($.trim(risposta)==="OK"){
                        location.reload();
                    }else{
                        nascondi_loader();
                        alert("Errore: "+risposta);
                    }
                },
                error:function(xhr){
                    nascondi_loader();
                    alert("Errore: "+(xhr.responseText || "Errore di comunicazione"));
                }
            });
        }
        
        function evidenzia_sottotipologia(obj){
            if($(obj).val()===""){
                $(obj).css({"border":"1px solid red","background-color":"#fff0f0"});
            }else{
                $(obj).css({"border":"","background-color":""});
            }
        }
        
    </script>
</head>

<body>

<div id="container">
    <jsp:include page="../_menu.jsp"></jsp:include>
    
    <div id="content">

        <h1><%=i.toString()%></h1>

        <div class="box">
            <a class="pulsante" href="<%=Utility.url%>/interventi/index.jsp?tipologia=<%=i.getTipologia()%>"><i class="fa-solid fa-arrow-left"></i> Torna alla Lista</a>
            <% if(!i.getId_contratto().equals("") && !utente.is_tecnico()){%>
                <a class="pulsante arancio" href="<%=Utility.url%>/documenti/documento.jsp?id_documento=<%=i.getId_contratto()%>"><i class="fa-solid fa-file-contract"></i> Vai al Contratto</a>
            <%}%>
            <%if(i.is_sopralluogo() && i.is_modulo_elettrico_presente()){%>
                <a class="pulsante granata" href="<%=Utility.url%>/interventi/intervento_modulo.jsp?id_intervento_modulo=<%=i.getId_modulo_elettrico()%>"><i class="fa-solid fa-bolt"></i> Modulo Elettrico</a>
            <%}%>

            <%if(i.is_sopralluogo() && i.is_modulo_idraulico_presente()){%>
                <a class="pulsante azzurro" href="<%=Utility.url%>/interventi/intervento_modulo.jsp?id_intervento_modulo=<%=i.getId_modulo_idraulico()%>"><i class="fa-solid fa-droplet"></i> Modulo Idraulico</a>
            <%}%>
            
            <%if(i.is_modulo_presente() && i.is_ticket()){%>
                <!--a class="pulsante viola" href="<%=Utility.url%>/interventi/intervento_modulo.jsp?id_intervento_modulo=<%=i.getId_intervento_modulo()%>"><i class="fa-solid fa-user-gear"></i> Ticket Lavorato Tecnico</a-->
            <%}%>
            
            <% if(!utente.is_tecnico()){%>
                <button type="button" class="pulsante cancella float-right" onclick="modifica_intervento(this)" id="stato" value="-1"><i class="fa-solid fa-trash"></i> Cancella</button>
            <%}%>
        </div>
        <div class="row">
            
            <!-- Dati Cliente -->
            <div class="col_50 float-left">
                <div class="box intervento-form">
                    <h2><i class="fa-solid fa-address-card" style="color:#2196F3;margin-right:8px;"></i> Dati Cliente</h2>
                    <table>
                        <tr>
                            <td colspan="4">
                                <label>Cliente <span class="campo-obbligatorio">*</span></label>
                                <input type="text" id="intestatario" value="<%=Utility.elimina_null(i.getIntestatario())%>" onchange="modifica_intervento(this);" required>
                            </td>
                        </tr>
                        <tr>
                            <td colspan="4">
                                <label>Referente</label>
                                <input type="text" id="referente" value="<%=Utility.elimina_null(i.getReferente())%>" onchange="modifica_intervento(this);">
                            </td>
                        </tr>
                    </table>

                    <table>
                        <tr>
                            <td style="width:45%;">
                                <label>Indirizzo <span class="campo-obbligatorio">*</span></label>
                                <input type="text" id="indirizzo" value="<%=Utility.elimina_null(i.getIndirizzo())%>" onchange="modifica_intervento(this);" required>
                            </td>
                            <td style="width:10%;">
                                <label>CAP</label>
                                <input type="text" id="cap" maxlength="5" value="<%=Utility.elimina_null(i.getCap())%>" onchange="modifica_intervento(this);">
                            </td>
                            <td style="width:35%;">
                                <label>Comune <span class="campo-obbligatorio">*</span></label>
                                <input type="text" id="comune" value="<%=Utility.elimina_null(i.getComune())%>" onchange="modifica_intervento(this);" required>
                            </td>
                            <td style="width:10%;">
                                <label>Provincia</label>
                                <input type="text" id="provincia" maxlength="2" value="<%=Utility.elimina_null(i.getProvincia())%>" onchange="modifica_intervento(this);">
                            </td>
                        </tr>
                    </table>

                    <table>
                        <tr>
                            <td style="width:33%;">
                                <label>Telefono</label>
                                <input type="text" id="telefono" value="<%=Utility.elimina_null(i.getTelefono())%>" onchange="modifica_intervento(this);">
                            </td>
                            <td style="width:33%;">
                                <label>Cellulare</label>
                                <input type="text" id="cellulare" value="<%=Utility.elimina_null(i.getCellulare())%>" onchange="modifica_intervento(this);">
                            </td>
                            <td style="width:33%;">
                                <label>E-mail</label>
                                <input type="email" id="email" value="<%=Utility.elimina_null(i.getEmail())%>" onchange="modifica_intervento(this);">
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
            
            <div class="col_50 float-left">
                <div class="box intervento-form">
                    <h2><i class="fa-solid fa-calendar-check" style="color:#4CAF50;margin-right:8px;"></i>Tipologia e Programmazione</h2>
                    <table>
                        <tr>
                            <td>
                                <label>Tipologia</label>
                                <select id="sottotipologia" onchange="modifica_intervento(this)" refresh="si">
                                    <option value=""></option>
                                    <option value="<%=Intervento.sottotipologia_elettrico%>" <%=Utility.selected_se_uguali(Intervento.sottotipologia_elettrico, i.getSottotipologia())%>>Elettrico</option>
                                    <option value="<%=Intervento.sottotipologia_idraulico%>" <%=Utility.selected_se_uguali(Intervento.sottotipologia_idraulico, i.getSottotipologia())%>>Idraulico</option>
                                </select>
                            </td>
                        </tr>
                    </table>  
                
                                
                <!-- PROGRAMMAZIONE -->
                
                   <table>
                       <tr>
                           <td style="width:25%;"><label>Data programmata</label></td>
                           <td>
                               <div class="intervento-data-ora <% if(utente.is_tecnico()){%> pointer_events_none<%}%>">
                                   <input type="date" id="data_programmata_data" value="<%=data_programmata.length()>=10?data_programmata.substring(0,10):""%>" onchange="modifica_data_ora_intervento('data_programmata');">
                                   <input type="time" id="data_programmata_ora" value="<%=data_programmata.length()>=16?data_programmata.substring(11,16):""%>" onchange="modifica_data_ora_intervento('data_programmata');">
                               </div>
                           </td>
                       </tr>
                       <tr>
                           <td><label>Data inizio</label></td>
                           <td>
                               <div class="intervento-data-ora">
                                   <input type="date" id="data_inizio_data" value="<%=data_inizio.length()>=10?data_inizio.substring(0,10):""%>" onchange="modifica_data_ora_intervento('data_inizio');">
                                   <input type="time" id="data_inizio_ora" value="<%=data_inizio.length()>=16?data_inizio.substring(11,16):""%>" onchange="modifica_data_ora_intervento('data_inizio');">
                               </div>
                           </td>
                       </tr>
                       <tr>
                           <td><label>Data fine</label></td>
                           <td>
                               <div class="intervento-data-ora">
                                   <input type="date" id="data_fine_data" value="<%=data_fine.length()>=10?data_fine.substring(0,10):""%>" onchange="modifica_data_ora_intervento('data_fine');">
                                   <input type="time" id="data_fine_ora" value="<%=data_fine.length()>=16?data_fine.substring(11,16):""%>" onchange="modifica_data_ora_intervento('data_fine');">
                               </div>
                           </td>
                       </tr>
                   </table>
               </div>
                               
                               
                <!-- ASSEGNAZIONE -->
                <% if(!utente.is_tecnico()){%>
                    <div class="box intervento-form" id="box_tecnici">
                        <table>
                            <tr>
                                <td>
                                    <label>Gestore</label>
                                    <select id="id_autore" onchange="modifica_intervento(this);">
                                        <option value=""></option>
                                        <% for(Soggetto u:GestioneSoggetto.getIstanza().ricerca_soggetto(" tipologia='UTENTE' and (ruolo='AMMINISTRATORE' OR ruolo='GESTORE_SOPRALLUOGHI') ", "", -1)){%>
                                            <option value="<%=u.getId()%>" <%=Utility.selected_se_uguali(u.getId(), i.getId_autore())%>><%=u.getCognome()%> <%=u.getNome()%></option>
                                        <%}%>
                                    </select>
                                </td>
                            </tr>
                            
                        </table>
                        
                        
                        
                        <h2><i class="fa-solid fa-users-gear"></i> Assegnazione</h2>
                        <div style="display:flex;gap:10px;align-items:center;flex-wrap:wrap;margin-bottom:15px;" >
                            <select id="id_tecnico" class="select-tecnico">
                                  <option value="">Seleziona a chi assegnare il <%=i.getTipologia().toLowerCase()%>...</option>
                                  <% if(i.is_sopralluogo()){%>
                                    <% for(Soggetto t:GestioneSoggetto.getIstanza().tecnici(" soggetto.stato='1' and soggetto.categoria LIKE '%"+i.getSottotipologia()+"%' ")){
                                        if(!(","+id_tecnici_assegnati+",").contains(","+t.getId()+",")){%>
                                            <option value="<%=t.getId()%>"><%=t.toString()%></option>
                                        <%}%>
                                    <%}%>
                                  <%}%>
                                  <% if(i.is_ticket()){%>
                                    <% for(Soggetto t:GestioneSoggetto.getIstanza().tecnici(" soggetto.stato='1' ")){
                                        if(!(","+id_tecnici_assegnati+",").contains(","+t.getId()+",")){%>
                                            <option value="<%=t.getId()%>"><%=t.toString()%></option>
                                        <%}%>
                                    <%}%>
                                  <%}%>
                              </select>
                              <button type="button" class="pulsante" onclick="assegna_tecnico();"><i class="fa-solid fa-plus"></i> Assegna</button>
                          </div>

                          <div id="elenco_tecnici">
                              <%if(tecnici_assegnati.isEmpty()){%>
                                  <div style="padding:15px;color:#777;background:#f8f9fa;border-radius:6px;">Nessuna assegnazione.</div>
                              <%}else{%>
                                  <table>
                                      <%for(InterventoTecnico tecnico:tecnici_assegnati){%>
                                          <tr>
                                              <td><i class="fa-solid fa-user-gear" style="color:#1764e8;margin-right:8px;"></i><%=tecnico.getTecnico_nome()%></td>
                                              <td style="width:90px;text-align:right;"><button type="button" class="pulsante cancella" onclick="rimuovi_tecnico('<%=tecnico.getId_tecnico()%>');"><i class="fa-solid fa-trash"></i></button></td>
                                          </tr>
                                      <%}%>
                                  </table>
                              <%}%>
                          </div>
                    </div>
                <%}%>
            </div>             
        </div>
            
        <div class="box intervento-form">
            <jsp:include page="_intervento_dati.jsp"></jsp:include>
        </div>
        
        </div>
    </div>
</body>
</html>
