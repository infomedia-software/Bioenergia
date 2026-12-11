<%@page import="beans.InterventoModulo"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>
<% InterventoModulo m=(InterventoModulo)request.getAttribute("modulo"); %>
<style>
.modulo-elettrico-schema{display:flex;align-items:center;gap:10px;flex-wrap:wrap;margin-bottom:16px;}
.modulo-elettrico-schema span{padding:10px;border:1px solid #cdd6e1;border-radius:6px;background:#f5f7fa;}

</style>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-solar-panel" style="color:#881337;"></i> Componenti impianto <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo">
                <label for="pannelli_quantita">Quantità pannelli</label>
                <input type="number" id="pannelli_quantita" value="<%=m.getPannelli_quantita()==0?"":String.valueOf(m.getPannelli_quantita())%>" min="0" step="1" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="pannelli_modello">Modello pannelli</label>
                <input type="text" id="pannelli_modello" value="<%=m.getPannelli_modello()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="inverter_quantita">Quantità inverter</label>
                <input type="number" id="inverter_quantita" value="<%=m.getInverter_quantita()==0?"":String.valueOf(m.getInverter_quantita())%>" min="0" step="1" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="inverter_modello">Modello inverter</label>
                <input type="text" id="inverter_modello" value="<%=m.getInverter_modello()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Batteria</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="batteria" value="si" <%="si".equals(m.getBatteria())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> SÌ</label>
                    <label class="modulo-checkbox"><input type="radio" name="batteria" value="no" <%="no".equals(m.getBatteria())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> NO</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="batteria_potenza">Potenza accumulo</label>
                <input type="number" id="batteria_potenza" value="<%=m.getBatteria_potenza()==0?"":String.valueOf(m.getBatteria_potenza())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Ottimizzatori</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="ottimizzatori" value="si" <%="si".equals(m.getOttimizzatori())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> SÌ</label>
                    <label class="modulo-checkbox"><input type="radio" name="ottimizzatori" value="no" <%="no".equals(m.getOttimizzatori())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> NO</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Colonnina ricarica veicoli</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="colonnina" value="si" <%="si".equals(m.getColonnina())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> SÌ</label>
                    <label class="modulo-checkbox"><input type="radio" name="colonnina" value="no" <%="no".equals(m.getColonnina())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> NO</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="colonnina_modello">Modello colonnina</label>
                <input type="text" id="colonnina_modello" value="<%=m.getColonnina_modello()%>" onchange="modifica_intervento_modulo(this);">
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-house" style="color:#881337;"></i> Tipo abitazione e copertura <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label>Tipo abitazione</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="abitazione_tipologia" value="singola" <%="singola".equals(m.getAbitazione_tipologia())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Singola</label>
                    <label class="modulo-checkbox"><input type="radio" name="abitazione_tipologia" value="bifamiliare" <%="bifamiliare".equals(m.getAbitazione_tipologia())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Bifamiliare</label>
                    <label class="modulo-checkbox"><input type="radio" name="abitazione_tipologia" value="a_schiera" <%="a_schiera".equals(m.getAbitazione_tipologia())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> A schiera</label>
                    <label class="modulo-checkbox"><input type="radio" name="abitazione_tipologia" value="condominio" <%="condominio".equals(m.getAbitazione_tipologia())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Condominio</label>
                    <label class="modulo-checkbox"><input type="radio" name="abitazione_tipologia" value="altro" <%="altro".equals(m.getAbitazione_tipologia())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Altro</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="abitazione_tipologia_altro">Altro tipo abitazione</label>
                <input type="text" class="no_controllo" id="abitazione_tipologia_altro" value="<%=m.getAbitazione_tipologia_altro()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="abitazione_piani">Numero piani</label>
                <input type="number" id="abitazione_piani" value="<%=m.getAbitazione_piani()==0?"":String.valueOf(m.getAbitazione_piani())%>" min="0" step="1" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="abitazione_altezza_grondaia">Altezza da terra a grondaia (m)</label>
                <input type="number" id="abitazione_altezza_grondaia" value="<%=m.getAbitazione_altezza_grondaia()==0?"":String.valueOf(m.getAbitazione_altezza_grondaia())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Tipo tetto</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="checkbox" name="tetto_tipologia" value="inclinato" <%=InterventoModulo.is_selezionato(m.getTetto_tipologia(),"inclinato")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Inclinato</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="tetto_tipologia" value="piano" <%=InterventoModulo.is_selezionato(m.getTetto_tipologia(),"piano")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Piano</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="tetto_tipologia" value="altro" <%=InterventoModulo.is_selezionato(m.getTetto_tipologia(),"altro")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Altro</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="tetto_tipologia_altro">Altro - tipo tetto</label>
                <input type="text" id="tetto_tipologia_altro" class="no_controllo" value="<%=m.getTetto_tipologia_altro()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Tipo copertura</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="checkbox" name="copertura_tipologia" value="tegola" <%=InterventoModulo.is_selezionato(m.getCopertura_tipologia(),"tegola")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Tegola</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="copertura_tipologia" value="coppi" <%=InterventoModulo.is_selezionato(m.getCopertura_tipologia(),"coppi")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Coppi</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="copertura_tipologia" value="lamiera_esistente" <%=InterventoModulo.is_selezionato(m.getCopertura_tipologia(),"lamiera_esistente")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Lamiera esistente</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="copertura_tipologia" value="altro" <%=InterventoModulo.is_selezionato(m.getCopertura_tipologia(),"altro")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Altro</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="copertura_tipologia_altro">Altro - tipo copertura</label>
                <input type="text" id="copertura_tipologia_altro" class="no_controllo" value="<%=m.getCopertura_tipologia_altro()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Tipo struttura</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="checkbox" name="struttura_tipologia" value="legno" <%=InterventoModulo.is_selezionato(m.getStruttura_tipologia(),"legno")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Legno</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="struttura_tipologia" value="legno_ventilato" <%=InterventoModulo.is_selezionato(m.getStruttura_tipologia(),"legno_ventilato")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Legno ventilato</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="struttura_tipologia" value="legno_con_tavelline" <%=InterventoModulo.is_selezionato(m.getStruttura_tipologia(),"legno_con_tavelline")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Legno con tavelline</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="struttura_tipologia" value="cls" <%=InterventoModulo.is_selezionato(m.getStruttura_tipologia(),"cls")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> CLS</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="struttura_tipologia" value="tavelloni" <%=InterventoModulo.is_selezionato(m.getStruttura_tipologia(),"tavelloni")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Tavelloni</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="struttura_tipologia" value="cls_tavelloni" <%=InterventoModulo.is_selezionato(m.getStruttura_tipologia(),"cls_tavelloni")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> CLS + tavelloni</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="struttura_tipologia" value="altro" <%=InterventoModulo.is_selezionato(m.getStruttura_tipologia(),"altro")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Altro</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="struttura_tipologia_altro">Altro - tipo struttura</label>
                <input type="text" id="struttura_tipologia_altro" class="no_controllo" value="<%=m.getStruttura_tipologia_altro()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Guaina</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="copertura_guaina" value="si" <%="si".equals(m.getCopertura_guaina())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> SÌ</label>
                    <label class="modulo-checkbox"><input type="radio" name="copertura_guaina" value="no" <%="no".equals(m.getCopertura_guaina())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> NO</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Stato copertura</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="copertura_stato" value="ottimo" <%="ottimo".equals(m.getCopertura_stato())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Ottimo</label>
                    <label class="modulo-checkbox"><input type="radio" name="copertura_stato" value="sufficiente" <%="sufficiente".equals(m.getCopertura_stato())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Sufficiente</label>
                    <label class="modulo-checkbox"><input type="radio" name="copertura_stato" value="pessimo" <%="pessimo".equals(m.getCopertura_stato())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Pessimo</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="copertura_note">Note</label>
                <textarea id="copertura_note" class="no_controllo" onchange="modifica_intervento_modulo(this);"><%=m.getCopertura_note()%></textarea>
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-helmet-safety" style="color:#881337;"></i> Messa in sicurezza <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label>Misure di sicurezza</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="checkbox" name="sicurezza_tipologia" value="cesta" <%=InterventoModulo.is_selezionato(m.getSicurezza_tipologia(),"cesta")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Cesta</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="sicurezza_tipologia" value="no_cesta" <%=InterventoModulo.is_selezionato(m.getSicurezza_tipologia(),"no_cesta")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Non utilizzo cesta</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="sicurezza_tipologia" value="parapetti" <%=InterventoModulo.is_selezionato(m.getSicurezza_tipologia(),"parapetti")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Parapetti</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="sicurezza_tipologia" value="trabattello" <%=InterventoModulo.is_selezionato(m.getSicurezza_tipologia(),"trabattello")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Trabattello</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="sicurezza_tipologia" value="ponteggio" <%=InterventoModulo.is_selezionato(m.getSicurezza_tipologia(),"ponteggio")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Ponteggio</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="sicurezza_tipologia" value="linea_vita_esistente" <%=InterventoModulo.is_selezionato(m.getSicurezza_tipologia(),"linea_vita_esistente")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Linea vita esistente</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="sicurezza_tipologia" value="scala" <%=InterventoModulo.is_selezionato(m.getSicurezza_tipologia(),"scala")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Scala</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="sicurezza_cesta_giorni">Utilizzo cesta - giorni</label>
                <input type="number" id="sicurezza_cesta_giorni" value="<%=m.getSicurezza_cesta_giorni()==0?"":String.valueOf(m.getSicurezza_cesta_giorni())%>" min="0" step="1" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Cesta su</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="sicurezza_cesta_su" value="suolo_cliente" <%="suolo_cliente".equals(m.getSicurezza_cesta_su())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Suolo cliente</label>
                    <label class="modulo-checkbox"><input type="radio" name="sicurezza_cesta_su" value="suolo_pubblico" <%="suolo_pubblico".equals(m.getSicurezza_cesta_su())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Suolo pubblico</label>
                    <label class="modulo-checkbox"><input type="radio" name="sicurezza_cesta_su" value="altra_proprieta" <%="altra_proprieta".equals(m.getSicurezza_cesta_su())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Altra proprietà</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="sicurezza_altro">Altro</label>
                <textarea id="sicurezza_altro" onchange="modifica_intervento_modulo(this);"><%=m.getSicurezza_altro()%></textarea>
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-bolt" style="color:#881337;"></i> Impianto di terra e interruttore generale <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label>Impianto di terra</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="impianto_terra" value="esistente" <%="esistente".equals(m.getImpianto_terra())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Esistente</label>
                    <label class="modulo-checkbox"><input type="radio" name="impianto_terra" value="da_realizzare" <%="da_realizzare".equals(m.getImpianto_terra())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Non presente - da realizzare</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="impianto_terra_sezione">Sezione impianto di terra</label>
                <input type="text" id="impianto_terra_sezione" value="<%=m.getImpianto_terra_sezione()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Interruttore generale a norma (fare foto)</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="interruttore_generale_a_norma" value="si" <%="si".equals(m.getInterruttore_generale_a_norma())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> SÌ</label>
                    <label class="modulo-checkbox"><input type="radio" name="interruttore_generale_a_norma" value="no" <%="no".equals(m.getInterruttore_generale_a_norma())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> NO</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="interruttore_generale_modello">Modello interruttore</label>
                <input type="text" id="interruttore_generale_modello" value="<%=m.getInterruttore_generale_modello()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="interruttore_generale_altro">Altro</label>
                <textarea id="interruttore_generale_altro" onchange="modifica_intervento_modulo(this);"><%=m.getInterruttore_generale_altro()%></textarea>
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-diagram-project" style="color:#881337;"></i> Schema semplificato impianto e misure <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo-intero modulo-elettrico-schema"><span>ENEL</span><i class="fa-solid fa-arrow-right"></i><span>Quadro generale abitazione</span><i class="fa-solid fa-arrow-right"></i><span>Inverter FTV</span><i class="fa-solid fa-arrow-right"></i><span>Pannelli fotovoltaici</span></div>
            <div class="modulo-campo">
                <label for="schema_enel_quadro_metri">ENEL - quadro generale (m)</label>
                <input type="number" id="schema_enel_quadro_metri" value="<%=m.getSchema_enel_quadro_metri()==0?"":String.valueOf(m.getSchema_enel_quadro_metri())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="schema_enel_quadro_sezione">ENEL - quadro generale (sezione cavo)</label>
                <input type="text" id="schema_enel_quadro_sezione" value="<%=m.getSchema_enel_quadro_sezione()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="schema_quadro_inverter_metri">Quadro generale - inverter (m)</label>
                <input type="number" id="schema_quadro_inverter_metri" value="<%=m.getSchema_quadro_inverter_metri()==0?"":String.valueOf(m.getSchema_quadro_inverter_metri())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="schema_inverter_pannelli_metri">Inverter - pannelli (m)</label>
                <input type="number" id="schema_inverter_pannelli_metri" value="<%=m.getSchema_inverter_pannelli_metri()==0?"":String.valueOf(m.getSchema_inverter_pannelli_metri())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="punto_a_ohm">Punto A (ENEL) - Ohm</label>
                <input type="number" id="punto_a_ohm" value="<%=m.getPunto_a_ohm()==0?"":String.valueOf(m.getPunto_a_ohm())%>" min="0" step="0.0001" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="punto_a_sezione_cavo">Punto A - sezione cavo</label>
                <input type="text" id="punto_a_sezione_cavo" value="<%=m.getPunto_a_sezione_cavo()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="punto_b_ohm">Punto B (quadro generale) - Ohm</label>
                <input type="number" id="punto_b_ohm" value="<%=m.getPunto_b_ohm()==0?"":String.valueOf(m.getPunto_b_ohm())%>" min="0" step="0.0001" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="punto_b_sezione_cavo">Punto B - sezione cavo</label>
                <input type="text" id="punto_b_sezione_cavo" value="<%=m.getPunto_b_sezione_cavo()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Contatore M2</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="contatore_m2" value="si" <%="si".equals(m.getContatore_m2())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> SÌ</label>
                    <label class="modulo-checkbox"><input type="radio" name="contatore_m2" value="no" <%="no".equals(m.getContatore_m2())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> NO</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="contatore_m2_sezione_cavo">Contatore M2 - sezione cavo</label>
                <input type="text" id="contatore_m2_sezione_cavo" value="<%=m.getContatore_m2_sezione_cavo()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="impianto_note">Note impianto elettrico (eseguire misure di impedenza con foto)</label>
                <textarea id="impianto_note" onchange="modifica_intervento_modulo(this);"><%=m.getImpianto_note()%></textarea>
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-layer-group" style="color:#881337;"></i> Componenti esistenti <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label>Componenti presenti (spuntare quelli esistenti)</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="checkbox" name="componenti_esistenti" value="pannelli" <%=InterventoModulo.is_selezionato(m.getComponenti_esistenti(),"pannelli")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Pannelli</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="componenti_esistenti" value="inverter" <%=InterventoModulo.is_selezionato(m.getComponenti_esistenti(),"inverter")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Inverter</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="componenti_esistenti" value="batteria" <%=InterventoModulo.is_selezionato(m.getComponenti_esistenti(),"batteria")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Batteria</label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="pannelli_esistenti_quantita">Pannelli - quantità</label>
                <input type="number" id="pannelli_esistenti_quantita" value="<%=m.getPannelli_esistenti_quantita()==0?"":String.valueOf(m.getPannelli_esistenti_quantita())%>" min="0" step="1" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="pannelli_esistenti_marca_modello">Pannelli - marca e modello</label>
                <input type="text" id="pannelli_esistenti_marca_modello" value="<%=m.getPannelli_esistenti_marca_modello()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="inverter_esistente_quantita">Inverter - quantità</label>
                <input type="number" id="inverter_esistente_quantita" value="<%=m.getInverter_esistente_quantita()==0?"":String.valueOf(m.getInverter_esistente_quantita())%>" min="0" step="1" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="inverter_esistente_marca_modello">Inverter - marca e modello</label>
                <input type="text" id="inverter_esistente_marca_modello" value="<%=m.getInverter_esistente_marca_modello()%>" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="batteria_esistente_quantita">Batteria - quantità</label>
                <input type="number" id="batteria_esistente_quantita" value="<%=m.getBatteria_esistente_quantita()==0?"":String.valueOf(m.getBatteria_esistente_quantita())%>" min="0" step="1" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="batteria_esistente_marca_modello">Batteria - marca e modello</label>
                <input type="text" id="batteria_esistente_marca_modello" value="<%=m.getBatteria_esistente_marca_modello()%>" onchange="modifica_intervento_modulo(this);">
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-location-dot" style="color:#881337;"></i> Posizionamento nuovi componenti e calata stringhe <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label for="posizione_inverter">Posizionamento Nuovo inverter</label>
                <textarea id="posizione_inverter" onchange="modifica_intervento_modulo(this);"><%=m.getPosizione_inverter()%></textarea>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="posizione_batteria">Posizionamento Nuova batteria</label>
                <textarea id="posizione_batteria" onchange="modifica_intervento_modulo(this);"><%=m.getPosizione_batteria()%></textarea>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="posizione_colonnina">Posizionamento Colonnina ricarica</label>
                <textarea id="posizione_colonnina" onchange="modifica_intervento_modulo(this);"><%=m.getPosizione_colonnina()%></textarea>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Calata stringhe</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="checkbox" name="calata_stringhe" value="esterna" <%=InterventoModulo.is_selezionato(m.getCalata_stringhe(),"esterna")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Esterna</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="calata_stringhe" value="interna" <%=InterventoModulo.is_selezionato(m.getCalata_stringhe(),"interna")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Interna</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Foratura</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="calata_stringhe_forare" value="si" <%="si".equals(m.getCalata_stringhe_forare())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Necessario forare</label>
                    <label class="modulo-checkbox"><input type="radio" name="calata_stringhe_forare" value="no" <%="no".equals(m.getCalata_stringhe_forare())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Non forare</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="calata_stringhe_note">Note calata stringhe</label>
                <textarea id="calata_stringhe_note" onchange="modifica_intervento_modulo(this);"><%=m.getCalata_stringhe_note()%></textarea>
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-wifi" style="color:#881337;"></i> Connessione Internet e backup <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label>Connessione Internet</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="checkbox" name="internet_tipologia" value="wifi" <%=InterventoModulo.is_selezionato(m.getInternet_tipologia(),"wifi")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Wi-Fi</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="internet_tipologia" value="2.4ghz" <%=InterventoModulo.is_selezionato(m.getInternet_tipologia(),"2.4ghz")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Segnale 2.4 GHz</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="internet_tipologia" value="via_cavo" <%=InterventoModulo.is_selezionato(m.getInternet_tipologia(),"via_cavo")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Via cavo</label>
                    <label class="modulo-checkbox"><input type="checkbox" name="internet_tipologia" value="assente" <%=InterventoModulo.is_selezionato(m.getInternet_tipologia(),"assente")?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Assente</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Intensità Wi-Fi</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="internet_wifi" value="forte" <%="forte".equals(m.getInternet_wifi())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Forte</label>
                    <label class="modulo-checkbox"><input type="radio" name="internet_wifi" value="debole" <%="debole".equals(m.getInternet_wifi())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Debole</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="internet_note">Note Internet</label>
                <textarea id="internet_note" class="no_controllo" onchange="modifica_intervento_modulo(this);"><%=m.getInternet_note()%></textarea>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Funzione backup</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox"><input type="radio" name="backup_tipologia" value="tutta_casa" <%="tutta_casa".equals(m.getBackup_tipologia())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Tutta la casa</label>
                    <label class="modulo-checkbox"><input type="radio" name="backup_tipologia" value="parziale" <%="parziale".equals(m.getBackup_tipologia())?"checked":""%> onchange="modifica_checkbox_modulo(this);"> Parziale</label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="backup_note">Note backup</label>
                <textarea id="backup_note" class="no_controllo" onchange="modifica_intervento_modulo(this);"><%=m.getBackup_note()%></textarea>
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-calendar-check" style="color:#881337;"></i> Potenza contatore e stima lavori <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label for="lavori_carico_cliente">Eventuali lavori a carico del cliente</label>
                <textarea id="lavori_carico_cliente" name="lavori_carico_cliente" class="no_controllo" onchange="modifica_intervento_modulo(this);"><%=m.getLavori_carico_cliente()%></textarea>
            </div>
            <div class="modulo-campo">
                <label for="contatore_potenza_esistente">Potenza contatore esistente (kW)</label>
                <input type="number" id="contatore_potenza_esistente" value="<%=m.getContatore_potenza_esistente()==0?"":String.valueOf(m.getContatore_potenza_esistente())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="stima_giorni_lavoro">Stima giorni necessari per fine lavori</label>
                <input type="number" id="stima_giorni_lavoro" value="<%=m.getStima_giorni_lavoro()==0?"":String.valueOf(m.getStima_giorni_lavoro())%>" min="0" step="1" onchange="modifica_intervento_modulo(this);">
            </div>
        </div>
    </div>
</div>
