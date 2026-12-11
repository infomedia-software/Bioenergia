<%@page import="gestioneDB.GestioneItems"%>
<%@page import="java.util.Map"%>
<%@page import="beans.Item"%>
<%@page import="beans.InterventoModulo"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="beans.Intervento"%>
<%@page import="beans.Soggetto"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    Soggetto utente=(Soggetto)session.getAttribute("utente");
    if(utente==null){
        response.sendRedirect(Utility.url+"/index.jsp?errore=Sessione Scaduta");
        return;
    }

    String id_intervento_modulo=Utility.elimina_null(request.getParameter("id_intervento_modulo"));

    if(!id_intervento_modulo.matches("[1-9][0-9]{0,9}")){
        response.sendError(400,"ID modulo non valido");
        return;
    }
    InterventoModulo m=GestioneIntervento.getIstanza().get_intervento_modulo(id_intervento_modulo);
    if(m==null || m.getId().equals("")){
        response.sendError(404,"Modulo non trovato");
        return;
    }

    String id_intervento=m.getId_intervento();
    Intervento i=GestioneIntervento.getIstanza().get_intervento(id_intervento);
    if(i==null || i.getId()==null || i.getId().equals("")){
        response.sendError(404,"Intervento non trovato");
        return;
    }
    
    String icona=m.is_elettrico()?"fa-bolt":m.is_idraulico()?"fa-droplet":"fa-ticket";
    String colore=m.is_elettrico()?"#881337":m.is_idraulico()?"#089ae9":"#64748b";

    request.setAttribute("modulo",m);
    request.setAttribute("intervento",i);
    
    String rif="INTERVENTO";
    String idrif=id_intervento;
    
    String titolo="Ticket #"+id_intervento;
    if(i.is_sopralluogo()){
        if(i.is_elettrico() || i.is_idraulico())
            titolo="Modulo sopralluogo "+m.toString();
        else
            titolo="Sopralluogo "+m.toString();
    }
%>

<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">

    <title><%=titolo%></title>

    <jsp:include page="../_importazioni.jsp"></jsp:include>
    <style>
        input[type="checkbox"].campo_errore,
        input[type="radio"].campo_errore {
            -webkit-appearance: none !important;
            appearance: none !important;
            outline: none !important;
            border: 2px solid #dc3545 !important;
            background: #fff !important;
            width: 26px !important;
            height: 26px !important;
            min-width: 26px !important;
            flex: 0 0 26px !important;
            box-sizing: border-box !important;
            padding: 0 !important;
        }

        input[type="checkbox"].campo_errore {
            border-radius: 4px !important;
        }

        input[type="radio"].campo_errore {
            border-radius: 50% !important;
        }

        textarea.campo_errore {
            border: 1px solid #dc3545 !important;
        }
        @media(max-width:767px){
            #content{
                padding-bottom: 150px;
            }
            input[type="checkbox"].campo_errore,
            input[type="radio"].campo_errore {
                width: 26px !important;
                min-width: 26px !important;
                max-width: 26px !important;

                height: 26px !important;
                min-height: 26px !important;
                max-height: 26px !important;

                flex: 0 0 26px !important;
                padding: 0 !important;
                margin: 0 !important;
                box-sizing: border-box !important;
                aspect-ratio: 1 / 1;
            }

            input[type="checkbox"].campo_errore {
                border-radius: 4px !important;
            }

            input[type="radio"].campo_errore {
                border-radius: 50% !important;
            }
        }
    </style>
    <script>

        var coda_salvataggi_modulo=[];
        var salvataggio_modulo_in_corso=false;

        $(function(){
            aggiorna_checkbox_modulo();
            aggiorna_avanzamento_checklist();
            $(".modulo-sezione-titolo").on("click",function(){
                $(this).toggleClass("chiuso");
                $(this).next(".modulo-sezione-contenuto").slideToggle(150);
            });
        });

        function modifica_intervento_modulo(campo){
            var nome=campo.name || campo.id;
            var valore=$(campo).val();
            if(!nome){
                return;
            }
            if(campo.type==="checkbox"){
                var valori=[];
                $("input[type='checkbox']").filter(function(){
                    return this.name===nome && this.checked;
                }).each(function(){
                    valori.push($(this).val());
                });
                valore=valori.join(",");
            }
            if(campo.type==="radio" && !campo.checked){
                return;
            }
            salva_campo_modulo(nome,valore,campo);
        }

        function salva_campo_modulo(nome,valore,campo){
            var elemento=$(campo).closest("label.modulo-checkbox,label.modulo-checklist-voce");
            if(elemento.length===0){
                elemento=$(campo);
            }
            elemento.removeClass("campo-salvato campo-errore");
            coda_salvataggi_modulo.push({
                nome:nome,
                valore:valore,
                elemento:elemento
            });
            esegui_salvataggio_modulo();

        }

        function esegui_salvataggio_modulo(){
            if(salvataggio_modulo_in_corso || coda_salvataggi_modulo.length===0){
                return;
            }
            salvataggio_modulo_in_corso=true;
            var operazione=coda_salvataggi_modulo.shift();
            $.ajax({
                type:"POST",
                url:"<%=Utility.url%>/interventi/__modifica_intervento_modulo.jsp",
                data:{
                    id_intervento_modulo:"<%=id_intervento_modulo%>",
                    campo_da_modificare:operazione.nome,
                    new_valore:operazione.valore
                },
                dataType:"text",
                success:function(risposta){
                    risposta=$.trim(risposta);
                    if(risposta==="OK"){
                        operazione.elemento.removeClass("campo-errore").addClass("campo-salvato");
                        setTimeout(function(){
                            operazione.elemento.removeClass("campo-salvato");
                        },1200);
                    }else{
                        operazione.elemento.addClass("campo-errore");
                        alert("Errore durante il salvataggio: "+risposta);
                    }
                },
                error:function(xhr){
                    operazione.elemento.addClass("campo-errore");
                    alert("Errore durante il salvataggio: "+(xhr.responseText || "Errore di comunicazione"));

                },
                complete:function(){
                    salvataggio_modulo_in_corso=false;
                    esegui_salvataggio_modulo();
                }
            });

        }

        function aggiorna_checkbox_modulo(){
            $(".modulo-checkbox,.modulo-checklist-voce").each(function(){
                $(this).toggleClass("selezionato",$(this).find("input").is(":checked"));
            });

        }

        function modifica_checkbox_modulo(campo){
            aggiorna_checkbox_modulo();
            aggiorna_avanzamento_checklist();
            modifica_intervento_modulo(campo);
        }

        function aggiorna_avanzamento_checklist(){
            var totale=$("input[type='checkbox'][name='checklist']").length;
            var completate=$("input[type='checkbox'][name='checklist']:checked").length;
            var percentuale=totale>0?Math.round(completate*100/totale):0;
            $("#checklist_avanzamento").text(completate+" / "+totale+" attività completate ("+percentuale+"%)");
            $("#checklist_progress_bar").css("width",percentuale+"%");
            $("#checklist_completata").toggle(totale>0 && completate===totale);
        }

        function torna_intervento(){
            if(salvataggio_modulo_in_corso || coda_salvataggi_modulo.length>0){
                alert("Attendere il completamento del salvataggio.");
                return;
            }

            if($(".campo-errore").length>0){
                if(!confirm("Alcuni campi potrebbero non essere stati salvati. Vuoi uscire comunque?")){
                    return;
                }
            }
            location.href="<%=Utility.url%>/interventi/intervento.jsp?id_intervento=<%=id_intervento%>";
        }

        window.addEventListener("beforeunload",function(e){
            if(salvataggio_modulo_in_corso || coda_salvataggi_modulo.length>0){
                e.preventDefault();
                e.returnValue="";
            }
        });
        
        function modifica_data_ora_intervento(campo){
            var data=$("#data_sopralluogo").val();
            var ora=$("#"+campo+"_ora").val();

            if(data===""){
                alert("Selezionare prima la data del sopralluogo.");
                return;
            }

            var valore=ora!==""?data+" "+ora+":00":"";

            $("#"+campo).val(valore);
            function_modifica_intervento('<%=id_intervento%>',campo,valore,'');
        }
        function aggiorna_intervento(){
            location.reload();
        }
        
        function controlla_campi_vuoti(){
            $("input, select, textarea").each(function(){

                var campo=$(this);
                var tipo=campo.attr("type");

                if(tipo=="hidden" || tipo=="button" || tipo=="submit" || campo.hasClass("no_controllo") || campo.prop("disabled") || campo.prop("readonly"))
                    return;

                // Checkbox e radio: almeno uno selezionato per gruppo
                if(tipo=="radio" || tipo=="checkbox"){

                    var nome=campo.attr("name");
                    var gruppo=campo;

                    if(nome){
                        gruppo=$("input[type='"+tipo+"']").filter(function(){
                            return this.name===nome;
                        }).not(".no_controllo, :disabled");
                    }

                    if(gruppo.filter(":checked").length>0)
                        gruppo.removeClass("campo_errore");
                    else
                        gruppo.addClass("campo_errore");

                    return;
                }

                // Input, select e textarea
                if($.trim(campo.val())=="")
                    campo.addClass("campo_errore");
                else
                    campo.removeClass("campo_errore");

            });
        }

        $(document).ready(function(){
            controlla_campi_vuoti();
        });

        $(document).ajaxComplete(function(event,xhr,settings){
            controlla_campi_vuoti();
        });

        $(document).on("change input","input, select, textarea",function(){
            controlla_campi_vuoti();
        });
    </script>

</head>

<body>

<div id="container">

    <jsp:include page="../_menu.jsp"></jsp:include>
    
    <%if(utente.is_tecnico()){%>
        <div id="barra_fixed_tecnico">
            <div class="barra-fixed-riga" id="barra_fixed_riga_1">
                <%
                    String indirizzo_navigazione=Utility.elimina_null(i.getIndirizzo())+" "+Utility.elimina_null(i.getCap())+" "+Utility.elimina_null(i.getComune())+" "+Utility.elimina_null(i.getProvincia())+", Italia";
                    String url_navigazione="https://www.google.com/maps/dir/?api=1&destination="+java.net.URLEncoder.encode(indirizzo_navigazione,"UTF-8");

                    String telefono_chiama=Utility.elimina_null(i.getCellulare()).trim();

                    if(telefono_chiama.equals(""))
                        telefono_chiama=Utility.elimina_null(i.getTelefono()).trim();

                    telefono_chiama=telefono_chiama.replaceAll("\\(.*?\\)","").replaceAll("[^0-9+]","");
                %>

                <%if(!Utility.elimina_null(i.getIndirizzo()).trim().equals("")){%>
                    <a class="pulsante azzurro" href="<%=url_navigazione%>" target="_blank" rel="noopener noreferrer"><i class="fa-solid fa-location-arrow"></i> Indicazioni stradali</a>
                <%}%>

                <%if(!telefono_chiama.equals("")){%>
                    <a class="pulsante ocra" href="tel:<%=telefono_chiama%>"><i class="fa-solid fa-phone"></i> Chiama</a>
                <%}%>

            </div>
            <div class="barra-fixed-riga" id="barra_fixed_riga_2">
                <button type="button" class="pulsante_medium float-right pulsante_upload" data-fixed-riga="2" data-fixed-ordine="1" onclick="uploadclick_<%=rif%>_<%=idrif%>();"><i class="fa-solid fa-plus"></i> Allega</button>
                <a class="pulsante viola <%if(i.getFirma_cliente()!=null && !i.getFirma_cliente().equals("")){%> ok <%}%>" data-fixed-riga="2" data-fixed-ordine="2" href="<%=Utility.url%>/firma.jsp?id_intervento=<%=id_intervento%>&campo_da_modificare=firma_cliente">
                    <i class="fa fa-pencil"></i> Firma Cliente
                </a>
            </div>
                    <div class="barra-fixed-riga " id="barra_fixed_riga_3">

                    <div class="situazioni-intervento">

                        <%
                            boolean lavoro_iniziato=!Utility.elimina_null(i.getData_inizio()).trim().equals("");
                            boolean lavoro_terminato=!Utility.elimina_null(i.getData_fine()).trim().equals("");
                            Map<String,Item> mappa_situazioni=GestioneItems.getIstanza().mappa("intervento","id_situazione"); 
                            for(Item item:mappa_situazioni.values()){

                                String id_situazione=String.valueOf(item.getId());
                                boolean selezionato=id_situazione.equals(i.getId_situazione());

                                if(item.is_bloccato())
                                    continue;

                                if(id_situazione.equals(Intervento.id_situazione_inizio_lavoro) && lavoro_iniziato)
                                    continue;

                                if(id_situazione.equals(Intervento.id_situazione_sospeso) && (!lavoro_iniziato || lavoro_terminato))
                                    continue;

                                if(id_situazione.equals(Intervento.id_situazione_fine_lavoro) && !lavoro_iniziato)
                                    continue;
                        %>

                            <button type="button" class="situazione-btn <%=selezionato?"selezionato":""%>" style="--colore-situazione:<%=item.getColore()%>;" onclick="seleziona_situazione_intervento(this,'<%=item.getId()%>','<%=i.getId()%>');"><%=item.getValore()%></button>

                        <%}%>

                    </div>

                </div>
        </div>
    <%}%>
    
    <div id="content">
        
        <h1><i class="fa-solid <%=icona%>" style="color:<%=colore%>;margin-right:8px;"></i><%=titolo%></h1>

        <div class="box">
            <% if(!utente.is_tecnico()){%>
                <button type="button" class="pulsante" onclick="torna_intervento();"><i class="fa-solid fa-arrow-left"></i> Torna al <%=i.getTipologia().toLowerCase()%></button>
            <%}else{%>
                <a href="<%=Utility.url%>/interventi/index.jsp?tipologia=<%=i.getTipologia()%>" class="pulsante" onclick="torna_intervento();"><i class="fa-solid fa-arrow-left"></i> Torna alla lista</a>
            <%}%>
            <%if(!Utility.elimina_null(i.getId_contratto()).equals("") && !utente.is_tecnico()){%>
                <a class="pulsante arancio" href="<%=Utility.url%>/documenti/documento.jsp?id_documento=<%=i.getId_contratto()%>"><i class="fa-solid fa-file-contract"></i> Vai al Contratto</a>
            <%}%>
            <a class="pulsante no_mobile viola <% if(i.getFirma_cliente()!=null && !i.getFirma_cliente().equals("")){%> ok <%}%>" href="<%=Utility.url%>/firma.jsp?id_intervento=<%=id_intervento%>&campo_da_modificare=firma_cliente">
                <i class="fa fa-pencil"></i> Firma Cliente
            </a>
            <% if(i.is_sopralluogo()){%>
                <%if(m.is_idraulico() || m.is_elettrico()){%>
                    <a class="pulsante nero float-right" target="_blank" href="<%=Utility.url%>/pdf/intervento/pdf_modulo.jsp?id_intervento_modulo=<%=m.getId()%>"><i class="fa-solid fa-file-pdf"></i> PDF</a>
                <%}%>
            <%}%>
            <% if(i.getFirma_cliente()!=null && !i.getFirma_cliente().equals("")){%> 
                <div class="height-10"></div>
                <pre>Firma apposta il <%=Utility.converti_datetime_formato_it(i.getFirma_cliente_data_ora())%></pre>
            <%}%>
        </div>

        
        <!-- DATI CLIENTE -->
        <div class="box intervento-form modulo-intestazione">
            <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-address-card" style="color:<%=colore%>;"></i> Dati Cliente <i class="fa-solid <%=utente.is_tecnico()?"fa-chevron-down":"fa-chevron-right"%> modulo-freccia"></i></h2>
            <div class="modulo-sezione-contenuto" style="<%=utente.is_tecnico()?"":"display:none;"%>">
                <div class="modulo-griglia">
                    <div class="modulo-campo">
                        <label>Cliente</label>
                        <div class="modulo-valore"><%=i.getIntestatario()%></div>
                    </div>
                    <% if(!i.getReferente().equals("")){%>
                    <div class="modulo-campo">
                        <label>Referente</label>
                        <div class="modulo-valore">
                            <% if(i.getReferente().equals("")){%>
                                <%=i.getIntestatario()%>
                            <%}else{%>
                                <%=i.getReferente()%>
                            <%}%>
                        </div>
                    </div>
                    <%}%>

                    <div class="modulo-campo modulo-campo-intero">
                        <label>Indirizzo <%=i.getTipologia().toLowerCase()%></label>
                        <div class="modulo-valore"><%=i.getIndirizzo()%> - <%=i.getCap()%> <%=i.getComune()%> (<%=i.getProvincia()%>)</div>
                    </div>

                    <div class="modulo-campo">
                        <label>Telefono / Cellulare</label>
                        <div class="modulo-valore"><%=i.getTelefono()%> <%=i.getCellulare()%></div>
                    </div>

                    <div class="modulo-campo">
                        <label>E-mail</label>
                        <div class="modulo-valore"><%=i.getEmail()%></div>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="box intervento-form modulo-sezione">
            <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-clipboard-list" style="color:<%=colore%>;"></i> Dettagli <i class="fa-solid <%=utente.is_tecnico()?"fa-chevron-down":"fa-chevron-right"%> modulo-freccia"></i></h2>
            <div class="modulo-sezione-contenuto">
                <jsp:include page="_intervento_dati.jsp"></jsp:include>
                <% if(i.is_sopralluogo()){%>
                    <% if(m.is_elettrico() || m.is_idraulico()){%>
                    <div class="box intervento-form modulo-sezione">
                        <div class="modulo-griglia">
                        <div class="modulo-campo">
                            <label>Tipologia contatore</label>

                            <select id="contatore_tipologia" onchange="modifica_intervento_modulo(this);">
                                <option value="">Seleziona...</option>
                                <option value="monofase" <%="monofase".equals(m.getContatore_tipologia())?"selected":""%>>Monofase</option>
                                <option value="trifase" <%="trifase".equals(m.getContatore_tipologia())?"selected":""%>>Trifase</option>
                            </select>

                        </div>

                        <div class="modulo-campo">
                            <label>Potenza contatore (kW)</label>
                            <input type="number" id="contatore_potenza" min="0" step="0.01" value="<%=m.getContatore_potenza()==0?"":m.getContatore_potenza()%>" onchange="modifica_intervento_modulo(this);">
                        </div>
                    </div>
                    </div>
                    <%}%>
                <%}%>
            </div>
        </div>
        <% if(i.is_sopralluogo()){%>           
            <% if(m.is_elettrico()){%>
                <!-- MODULO ELETTRICO -->
                <jsp:include page="_modulo_elettrico.jsp"></jsp:include>
            <%}%>

            <% if(m.is_idraulico()){%>
                <!-- MODULO IDRAULICO -->
                <jsp:include page="_modulo_idraulico.jsp"></jsp:include>
            <%}%>

            <% if(m.is_elettrico() || m.is_idraulico()){%>
                <!-- CHECKLIST -->
                <jsp:include page="_modulo_checklist.jsp"></jsp:include>
            <%}%>
        <%}%>
    </div>

</div>

</body>
</html>