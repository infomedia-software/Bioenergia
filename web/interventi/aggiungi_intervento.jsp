<%@page import="gestioneDB.GestioneSoggetto"%>
<%@page import="beans.Intervento"%>
<%@page import="beans.Soggetto"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<%
    Soggetto utente=(Soggetto)session.getAttribute("utente");
    String tipologia=Utility.elimina_null(request.getParameter("tipologia")).trim().toUpperCase();
    if(!tipologia.equals(Intervento.tipologia_sopralluogo))
        tipologia=Intervento.tipologia_ticket;
    if(utente==null)
        tipologia=Intervento.tipologia_ticket;
    boolean sopralluogo=tipologia.equals("SOPRALLUOGO");
    String titolo_pagina=sopralluogo?"Nuovo Sopralluogo":"Nuovo Ticket";
    String id_soggetto=Utility.elimina_null(request.getParameter("id_soggetto"));
    Soggetto cliente=null;
    String intestatario="";
    String referente="";
    String indirizzo="";
    String cap="";
    String comune="";
    String provincia="";
    String telefono="";
    String cellulare="";
    String email="";
    if(!id_soggetto.equals("")){
        cliente=GestioneSoggetto.getIstanza().get_soggetto(id_soggetto);
        intestatario=cliente.toString();
        referente=cliente.getReferente();
        indirizzo=cliente.getIndirizzo();
        cap=cliente.getCap();
        comune=cliente.getComune();
        provincia=cliente.getProvincia();
        telefono=cliente.getTelefono();
        cellulare=cliente.getCellulare();
        email=cliente.getEmail();
    }
%>
<!DOCTYPE html>
<html>
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=UTF-8">
    <title><%=titolo_pagina%> | <%=Utility.nome_software%></title>

    <jsp:include page="../_importazioni.jsp"></jsp:include>

    <script type="text/javascript">
        $(function(){$("#intestatario").focus();})

        function aggiungi_intervento(){
            var titolo=$.trim($("#titolo").val());
            var intestatario=$.trim($("#intestatario").val());
            var indirizzo=$.trim($("#indirizzo").val());
            var comune=$.trim($("#comune").val());
            if(titolo===""){
                alert("Inserire l'oggetto dell'intervento");
                $("#titolo").focus();
                return;
            }

            if(intestatario===""){
                alert("Inserire il nominativo del cliente");
                $("#intestatario").focus();
                return;
            }

            if(indirizzo==="" || comune===""){
                alert("Inserire indirizzo e comune");
                return;
            }

            mostra_loader("Creazione <%=sopralluogo?"sopralluogo":"ticket"%>...");

            $.ajax({
                type:"POST",
                url:"<%=Utility.url%>/interventi/__aggiungi_intervento.jsp",
                data:$("#form_aggiungi_intervento").serialize(),
                dataType:"text",
                timeout:20000,
                success:function(risposta){
                    risposta=$.trim(risposta);
                    if(/^\d+$/.test(risposta)){
                        <% if(sopralluogo){%>
                            window.location="<%=Utility.url%>/interventi/intervento.jsp?id_intervento="+risposta;
                        <%}else{%>
                            nascondi_loader();
                            mostra_popup("<%=Utility.url%>/interventi/_aggiungi_allegato.jsp?rif=INTERVENTO&idrif="+risposta);
                        <%}%>
                    }else{
                        nascondi_loader();
                        alert("Errore durante la creazione: "+risposta);
                    }
                },
                error:function(xhr){
                    nascondi_loader();
                    alert("Errore durante la creazione: "+(xhr.responseText || "Errore di comunicazione"));
                }
            });
        }

        function seleziona_soggetto(inField){
            var id_soggetto=inField.getAttribute("id_soggetto");                
            mostra_loader("Recupero dati cliente in corso...");
            location.href="<%=Utility.url%>/interventi/aggiungi_intervento.jsp?tipologia=<%=tipologia%>&id_soggetto="+id_soggetto;
        }
    </script>

    <style>
        .intervento-form label{
            display:block;
            margin-bottom:5px;
            font-weight:600;
        }

        .intervento-form input,
        .intervento-form select,
        .intervento-form textarea{
            width:100%;
            box-sizing:border-box;
        }

        .intervento-form textarea{
            min-height:110px;
            resize:vertical;
        }

        .intervento-form td{
            vertical-align:top;
            padding:9px;
        }

        .intervento-form .campo-obbligatorio{
            color:#d32f2f;
        }

        @media(max-width:700px){
            .intervento-form table,
            .intervento-form tbody,
            .intervento-form tr,
            .intervento-form td{
                display:block;
                width:100%!important;
                box-sizing:border-box;
            }
        }
    </style>
</head>

<body>

<div id="container">
    <jsp:include page="../_menu.jsp"></jsp:include>
    <div id="content">
        <div id="div_aggiungi_intervento">
            <h1><%=titolo_pagina%></h1>
            <div class="box intervento-form">
                <form method="post" id="form_aggiungi_intervento" onsubmit="event.preventDefault();aggiungi_intervento();">
                    <input type="hidden" name="tipologia" value="<%=tipologia%>">
                    <input type="hidden" id="id_soggetto" name="id_soggetto" value="<%=id_soggetto%>">
                    
                    <h2>
                        Dati Cliente
                        <% if(utente!=null){%>
                            <button type="button" class="pulsante_small float-right" onclick="mostra_popup('<%=Utility.url%>/soggetto/_ricerca_soggetto.jsp?tipologia=CLIENTE')"><i class="fa fa-search"></i></button>
                        <%}%>
                    </h2>

                    <table>
                        <tr>
                            <td colspan="4">
                                <label>Cliente<span class="campo-obbligatorio">*</span></label>
                                <input type="text" id="intestatario" name="intestatario" value="<%=intestatario%>" required placeholder="Nome e cognome o ragione sociale">
                            </td>
                        </tr>
                        <% if(sopralluogo){%>
                        <tr>
                            <td colspan="4">
                                <label>Referente</label>
                                <input type="text" id="referente" name="referente" value="<%=referente%>" placeholder="Inserire se differente dal cliente">
                            </td>
                        </tr>
                        <%}%>
                        <tr>
                            <td style="width:45%;">
                                <label>Indirizzo <span class="campo-obbligatorio">*</span></label>
                                <input type="text" id="indirizzo" name="indirizzo" value="<%=indirizzo%>" required>
                            </td>

                            <td style="width:10%;">
                                <label>CAP</label>
                                <input type="text" id="cap" name="cap" maxlength="5" value="<%=cap%>">
                            </td>

                            <td style="width:35%;">
                                <label>Comune <span class="campo-obbligatorio">*</span></label>
                                <input type="text" id="comune" name="comune" value="<%=comune%>" required>
                            </td>

                            <td style="width:10%;">
                                <label>Provincia</label>
                                <input type="text" id="provincia" name="provincia" value="<%=provincia%>" maxlength="2">
                            </td>
                        </tr>
                    </table>

                    <table>
                        <tr>
                            <td style="width:33%;">
                                <label>Telefono</label>
                                <input type="text" id="telefono" name="telefono" value="<%=telefono%>">
                            </td>
                            
                            <td style="width:33%;">
                                <label>Cellulare<span class="campo-obbligatorio">*</span></label>
                                <input type="text" id="cellulare" name="cellulare" required="true" value="<%=cellulare%>">
                            </td>
                            
                            <td style="width:33%;">
                                <label>E-mail<span class="campo-obbligatorio">*</span></label>
                                <input type="email" id="email" name="email" value="<%=email%>" required="true">
                            </td>
                        </tr>
                    </table>

                    <table>
                        <% if(sopralluogo){%>
                        <tr>
                            <td>
                                <label>Tipologia <%=tipologia.toLowerCase()%></label>
                                <select id="sottotipologia" name="sottotipologia">
                                    <option value="">Seleziona tipologia</option>
                                    <option value="<%=Intervento.sottotipologia_elettrico%>">Elettrico</option>
                                    <option value="<%=Intervento.sottotipologia_idraulico%>">Idraulico</option>
                                </select>
                            </td>

                            <!--td style="width:50%;">
                                <label>Data programmata</label>
                                <input type="datetime-local" id="data_programmata" name="data_programmata">
                            </td-->
                        </tr>
                        <%}%>
                        <tr>
                            <td colspan="2">
                                <label>Oggetto <span class="campo-obbligatorio">*</span></label>
                                <input type="text" id="titolo" name="titolo" maxlength="255" required placeholder="<%=sopralluogo?"Sopralluogo tecnico":"Descrizione sintetica del problema"%>">
                            </td>
                        </tr>
                        
                            <tr>
                                <td colspan="2">
                                    <label>Descrizione <%=tipologia%></label>
                                    <textarea id="descrizione" name="descrizione" placeholder="Inserire i dettagli dell'intervento..."></textarea>
                                </td>
                            </tr>

                            <tr style="display: none;">
                                <td colspan="2">
                                    <label>Priorità</label>
                                    <select id="priorita" name="priorita" style="min-width: 100%;">
                                        <option value="BASSA">Bassa</option>
                                        <option value="NORMALE" selected>Normale</option>
                                        <option value="ALTA">Alta</option>
                                        <option value="URGENTE">Urgente</option>
                                    </select>
                                </td>

                            </tr>
                        
                    </table>
                    <table>
                        <tr>
                            <td style="text-align:right;">
                                <button type="submit" class="pulsante verde"><i class="fa-solid fa-save"></i> Continua</button>
                            </td>
                        </tr>
                    </table>
                </form>
            </div>
        </div>
    </div>
</div>

</body>
</html>
