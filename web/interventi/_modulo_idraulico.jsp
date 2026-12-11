<%@page import="beans.InterventoModulo"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>

<%
    InterventoModulo m=(InterventoModulo)request.getAttribute("modulo");
    if(m==null || !m.is_idraulico()) return;
%>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-screwdriver-wrench" style="color:#089ae9;"></i> Tipologia di intervento <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label>Tipologia di intervento</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getTipologia_intervento(),"caldaia_ibrida"))?"selezionato":""%>">
                        <input type="checkbox" name="tipologia_intervento" value="caldaia_ibrida" <%=(InterventoModulo.is_selezionato(m.getTipologia_intervento(),"caldaia_ibrida"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Installazione caldaia ibrida (caldaia a condensazione + pompa di calore)</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getTipologia_intervento(),"caldaia_elettrica_pura"))?"selezionato":""%>">
                        <input type="checkbox" name="tipologia_intervento" value="caldaia_elettrica_pura" <%=(InterventoModulo.is_selezionato(m.getTipologia_intervento(),"caldaia_elettrica_pura"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Installazione caldaia elettrica pura</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getTipologia_intervento(),"altro"))?"selezionato":""%>">
                        <input type="checkbox" name="tipologia_intervento" value="altro" <%=(InterventoModulo.is_selezionato(m.getTipologia_intervento(),"altro"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Altro</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="tipologia_intervento_altro">Specificare altro</label>
                <input type="text" class="no_controllo" id="tipologia_intervento_altro" name="tipologia_intervento_altro" value="<%=m.getTipologia_intervento_altro()%>" maxlength="255" class="no_controllo" onchange="modifica_intervento_modulo(this);">
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-fire" style="color:#089ae9;"></i> Impianto di riscaldamento esistente <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo">
                <label>Tipologia generatore attuale</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"caldaia_gas"))?"selezionato":""%>">
                        <input type="checkbox" name="generatore_tipologia" value="caldaia_gas" <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"caldaia_gas"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Caldaia a gas</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"caldaia_gpl"))?"selezionato":""%>">
                        <input type="checkbox" name="generatore_tipologia" value="caldaia_gpl" <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"caldaia_gpl"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Caldaia GPL</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"caldaia_gasolio"))?"selezionato":""%>">
                        <input type="checkbox" name="generatore_tipologia" value="caldaia_gasolio" <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"caldaia_gasolio"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Caldaia gasolio</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"pompa_di_calore"))?"selezionato":""%>">
                        <input type="checkbox" name="generatore_tipologia" value="pompa_di_calore" <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"pompa_di_calore"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Pompa di calore</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"altro"))?"selezionato":""%>">
                        <input type="checkbox" name="generatore_tipologia" value="altro" <%=(InterventoModulo.is_selezionato(m.getGeneratore_tipologia(),"altro"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Altro</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label>Tipologia distribuzione</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getDistribuzione_tipologia(),"radiatori"))?"selezionato":""%>">
                        <input type="checkbox" name="distribuzione_tipologia" value="radiatori" <%=(InterventoModulo.is_selezionato(m.getDistribuzione_tipologia(),"radiatori"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Radiatori</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getDistribuzione_tipologia(),"pannelli_radianti"))?"selezionato":""%>">
                        <input type="checkbox" name="distribuzione_tipologia" value="pannelli_radianti" <%=(InterventoModulo.is_selezionato(m.getDistribuzione_tipologia(),"pannelli_radianti"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Pannelli radianti a pavimento</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getDistribuzione_tipologia(),"ventilconvettori"))?"selezionato":""%>">
                        <input type="checkbox" name="distribuzione_tipologia" value="ventilconvettori" <%=(InterventoModulo.is_selezionato(m.getDistribuzione_tipologia(),"ventilconvettori"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Ventilconvettori</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getDistribuzione_tipologia(),"altro"))?"selezionato":""%>">
                        <input type="checkbox" name="distribuzione_tipologia" value="altro" <%=(InterventoModulo.is_selezionato(m.getDistribuzione_tipologia(),"altro"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Altro</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="generatore_altro">Altro generatore</label>
                <input type="text" id="generatore_altro" name="generatore_altro" value="<%=m.getGeneratore_altro()%>" class="no_controllo" maxlength="255" class="no_controllo" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="distribuzione_altro">Altra distribuzione</label>
                <input type="text" id="distribuzione_altro" name="distribuzione_altro" value="<%=m.getDistribuzione_altro()%>" class="no_controllo" maxlength="255" class="no_controllo" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="generatore_marca_modello">Marca e modello generatore esistente</label>
                <input type="text" id="generatore_marca_modello" name="generatore_marca_modello" value="<%=m.getGeneratore_marca_modello()%>" maxlength="255" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="generatore_potenza">Potenza nominale (kW)</label>
                <input type="number" id="generatore_potenza" name="generatore_potenza" value="<%=m.getGeneratore_potenza()==0?"":String.valueOf(m.getGeneratore_potenza())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label>Presenza di accumulo ACS (acqua calda sanitaria)</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("si".equals(m.getAccumulo_acs()))?"selezionato":""%>">
                        <input type="radio" name="accumulo_acs" value="si" <%=("si".equals(m.getAccumulo_acs()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Sì</span>
                    </label>
                    <label class="modulo-checkbox <%=("no".equals(m.getAccumulo_acs()))?"selezionato":""%>">
                        <input type="radio" name="accumulo_acs" value="no" <%=("no".equals(m.getAccumulo_acs()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>No</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="accumulo_capacita">Capacità accumulo (litri)</label>
                <input type="number" id="accumulo_capacita" name="accumulo_capacita" value="<%=m.getAccumulo_capacita()==0?"":String.valueOf(m.getAccumulo_capacita())%>" min="0" step="0.01" class="no_controllo" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label>Produzione ACS</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getProduzione_acs(),"istantanea"))?"selezionato":""%>">
                        <input type="checkbox" name="produzione_acs" value="istantanea" <%=(InterventoModulo.is_selezionato(m.getProduzione_acs(),"istantanea"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Istantanea</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getProduzione_acs(),"bollitore"))?"selezionato":""%>">
                        <input type="checkbox" name="produzione_acs" value="bollitore" <%=(InterventoModulo.is_selezionato(m.getProduzione_acs(),"bollitore"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Con bollitore</span>
                    </label>
                    <label class="modulo-checkbox <%=(InterventoModulo.is_selezionato(m.getProduzione_acs(),"altro"))?"selezionato":""%>">
                        <input type="checkbox" name="produzione_acs" value="altro" <%=(InterventoModulo.is_selezionato(m.getProduzione_acs(),"altro"))?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                        <span>Altro</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="produzione_acs_altro">Altra produzione ACS</label>
                <input type="text" id="produzione_acs_altro" name="produzione_acs_altro" value="<%=m.getProduzione_acs_altro()%>" class="no_controllo" maxlength="255" class="no_controllo" onchange="modifica_intervento_modulo(this);">
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-house" style="color:#089ae9;"></i> Posizionamento unità interna <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label>Posizione prevista</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("stesso_punto".equals(m.getInterna_posizione()))?"selezionato":""%>">
                        <input type="radio" name="interna_posizione" value="stesso_punto" <%=("stesso_punto".equals(m.getInterna_posizione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Nello stesso punto dell’attuale generatore (in sostituzione di quello esistente)</span>
                    </label>
                    <label class="modulo-checkbox <%=("altro".equals(m.getInterna_posizione()))?"selezionato":""%>">
                        <input type="radio" name="interna_posizione" value="altro" <%=("altro".equals(m.getInterna_posizione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Altro locale</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="interna_posizione_altro">Specificare altro locale (essere il più precisi possibile)</label>
                <input type="text" id="interna_posizione_altro" name="interna_posizione_altro" value="<%=m.getInterna_posizione_altro()%>" maxlength="255" class="no_controllo" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Installazione</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("parete".equals(m.getInterna_installazione()))?"selezionato":""%>">
                        <input type="radio" name="interna_installazione" value="parete" <%=("parete".equals(m.getInterna_installazione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>A parete</span>
                    </label>
                    <label class="modulo-checkbox <%=("pavimento".equals(m.getInterna_installazione()))?"selezionato":""%>">
                        <input type="radio" name="interna_installazione" value="pavimento" <%=("pavimento".equals(m.getInterna_installazione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>A pavimento</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label for="interna_larghezza">Larghezza (cm)</label>
                <input type="number" id="interna_larghezza" name="interna_larghezza" value="<%=m.getInterna_larghezza()==0?"":String.valueOf(m.getInterna_larghezza())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="interna_altezza">Altezza (cm)</label>
                <input type="number" id="interna_altezza" name="interna_altezza" value="<%=m.getInterna_altezza()==0?"":String.valueOf(m.getInterna_altezza())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="interna_profondita">Profondità (cm)</label>
                <input type="number" id="interna_profondita" name="interna_profondita" value="<%=m.getInterna_profondita()==0?"":String.valueOf(m.getInterna_profondita())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label>Necessità di modifiche agli attacchi idraulici esistenti</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("no".equals(m.getInterna_modifica_attacchi()))?"selezionato":""%>">
                        <input type="radio" name="interna_modifica_attacchi" value="no" <%=("no".equals(m.getInterna_modifica_attacchi()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>No</span>
                    </label>
                    <label class="modulo-checkbox <%=("si".equals(m.getInterna_modifica_attacchi()))?"selezionato":""%>">
                        <input type="radio" name="interna_modifica_attacchi" value="si" <%=("si".equals(m.getInterna_modifica_attacchi()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Sì</span>
                    </label>
                    <label class="modulo-checkbox <%=("da_verificare".equals(m.getInterna_modifica_attacchi()))?"selezionato":""%>">
                        <input type="radio" name="interna_modifica_attacchi" value="da_verificare" <%=("da_verificare".equals(m.getInterna_modifica_attacchi()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Da verificare</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="interna_note">Note e criticità riscontrate</label>
                <textarea id="interna_note" name="interna_note" class="no_controllo" onchange="modifica_intervento_modulo(this);"><%=m.getInterna_note()%></textarea>
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-fan" style="color:#089ae9;"></i> Posizionamento unità esterna (pompa di calore) <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo">
                <label>Posizione prevista</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("balcone".equals(m.getEsterna_posizione()))?"selezionato":""%>">
                        <input type="radio" name="esterna_posizione" value="balcone" <%=("balcone".equals(m.getEsterna_posizione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Balcone</span>
                    </label>
                    <label class="modulo-checkbox <%=("terrazzo".equals(m.getEsterna_posizione()))?"selezionato":""%>">
                        <input type="radio" name="esterna_posizione" value="terrazzo" <%=("terrazzo".equals(m.getEsterna_posizione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Terrazzo</span>
                    </label>
                    <label class="modulo-checkbox <%=("giardino".equals(m.getEsterna_posizione()))?"selezionato":""%>">
                        <input type="radio" name="esterna_posizione" value="giardino" <%=("giardino".equals(m.getEsterna_posizione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Giardino</span>
                    </label>
                    <label class="modulo-checkbox <%=("parete_esterna".equals(m.getEsterna_posizione()))?"selezionato":""%>">
                        <input type="radio" name="esterna_posizione" value="parete_esterna" <%=("parete_esterna".equals(m.getEsterna_posizione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Parete esterna</span>
                    </label>
                    <label class="modulo-checkbox <%=("copertura".equals(m.getEsterna_posizione()))?"selezionato":""%>">
                        <input type="radio" name="esterna_posizione" value="copertura" <%=("copertura".equals(m.getEsterna_posizione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Copertura</span>
                    </label>
                    <label class="modulo-checkbox <%=("altro".equals(m.getEsterna_posizione()))?"selezionato":""%>">
                        <input type="radio" name="esterna_posizione" value="altro" <%=("altro".equals(m.getEsterna_posizione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Altro</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label>Tipologia installazione</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("pavimento".equals(m.getEsterna_installazione()))?"selezionato":""%>">
                        <input type="radio" name="esterna_installazione" value="pavimento" <%=("pavimento".equals(m.getEsterna_installazione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>A pavimento</span>
                    </label>
                    <label class="modulo-checkbox <%=("parete_staffe".equals(m.getEsterna_installazione()))?"selezionato":""%>">
                        <input type="radio" name="esterna_installazione" value="parete_staffe" <%=("parete_staffe".equals(m.getEsterna_installazione()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>A parete con staffe</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="esterna_posizione_altro">Specificare altra posizione</label>
                <input type="text" id="esterna_posizione_altro" name="esterna_posizione_altro" value="<%=m.getEsterna_posizione_altro()%>" maxlength="255" class="no_controllo" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="esterna_spazio_disponibile">Spazio disponibile per unità esterna</label>
                <input type="text" id="esterna_spazio_disponibile" name="esterna_spazio_disponibile" value="<%=m.getEsterna_spazio_disponibile()%>" maxlength="255" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label for="esterna_distanza">Distanza indicativa tra unità interna ed esterna (m)</label>
                <input type="number" id="esterna_distanza" name="esterna_distanza" value="<%=m.getEsterna_distanza()==0?"":String.valueOf(m.getEsterna_distanza())%>" min="0" step="0.01" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label>Possibilità di passaggio tubazioni</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("si".equals(m.getEsterna_passaggio_tubazioni()))?"selezionato":""%>">
                        <input type="radio" name="esterna_passaggio_tubazioni" value="si" <%=("si".equals(m.getEsterna_passaggio_tubazioni()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Sì</span>
                    </label>
                    <label class="modulo-checkbox <%=("no".equals(m.getEsterna_passaggio_tubazioni()))?"selezionato":""%>">
                        <input type="radio" name="esterna_passaggio_tubazioni" value="no" <%=("no".equals(m.getEsterna_passaggio_tubazioni()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>No</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label>Necessità di carotaggi o opere murarie</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("si".equals(m.getEsterna_opere_murarie()))?"selezionato":""%>">
                        <input type="radio" name="esterna_opere_murarie" value="si" <%=("si".equals(m.getEsterna_opere_murarie()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Sì</span>
                    </label>
                    <label class="modulo-checkbox <%=("no".equals(m.getEsterna_opere_murarie()))?"selezionato":""%>">
                        <input type="radio" name="esterna_opere_murarie" value="no" <%=("no".equals(m.getEsterna_opere_murarie()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>No</span>
                    </label>
                </div>
            </div>
        </div>
    </div>
</div>

<div class="box intervento-form modulo-sezione">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-droplet" style="color:#089ae9;"></i> Scarico fumi e condensa <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div class="modulo-griglia">
            <div class="modulo-campo modulo-campo-intero">
                <label>Presenza scarico fumi esistente</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("si".equals(m.getScarico_fumi_esistente()))?"selezionato":""%>">
                        <input type="radio" name="scarico_fumi_esistente" value="si" <%=("si".equals(m.getScarico_fumi_esistente()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Sì</span>
                    </label>
                    <label class="modulo-checkbox <%=("no".equals(m.getScarico_fumi_esistente()))?"selezionato":""%>">
                        <input type="radio" name="scarico_fumi_esistente" value="no" <%=("no".equals(m.getScarico_fumi_esistente()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>No</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label>Tipologia scarico</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("canna_fumaria".equals(m.getScarico_fumi_tipologia()))?"selezionato":""%>">
                        <input type="radio" name="scarico_fumi_tipologia" value="canna_fumaria" class="no_controllo" <%=("canna_fumaria".equals(m.getScarico_fumi_tipologia()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Canna fumaria</span>
                    </label>
                    <label class="modulo-checkbox <%=("parete".equals(m.getScarico_fumi_tipologia()))?"selezionato":""%>">
                        <input type="radio" name="scarico_fumi_tipologia" value="parete" class="no_controllo" <%=("parete".equals(m.getScarico_fumi_tipologia()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Scarico a parete</span>
                    </label>
                    <label class="modulo-checkbox <%=("altro".equals(m.getScarico_fumi_tipologia()))?"selezionato":""%>">
                        <input type="radio" name="scarico_fumi_tipologia" value="altro" class="no_controllo" <%=("altro".equals(m.getScarico_fumi_tipologia()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Altro</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label>Scarico fumi riutilizzabile</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("si".equals(m.getScarico_fumi_riutilizzabile()))?"selezionato":""%>">
                        <input type="radio" name="scarico_fumi_riutilizzabile" value="si" class="no_controllo" <%=("si".equals(m.getScarico_fumi_riutilizzabile()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Sì</span>
                    </label>
                    <label class="modulo-checkbox <%=("no".equals(m.getScarico_fumi_riutilizzabile()))?"selezionato":""%>">
                        <input type="radio" name="scarico_fumi_riutilizzabile" value="no" class="no_controllo" <%=("no".equals(m.getScarico_fumi_riutilizzabile()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>No</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="scarico_fumi_altro">Specificare altra tipologia scarico</label>
                <input type="text" id="scarico_fumi_altro" name="scarico_fumi_altro" value="<%=m.getScarico_fumi_altro()%>" maxlength="255" class="no_controllo" onchange="modifica_intervento_modulo(this);">
            </div>
            <div class="modulo-campo">
                <label>Scarico condensa disponibile</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("si".equals(m.getScarico_condensa_disponibile()))?"selezionato":""%>">
                        <input type="radio" name="scarico_condensa_disponibile" value="si" <%=("si".equals(m.getScarico_condensa_disponibile()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Sì</span>
                    </label>
                    <label class="modulo-checkbox <%=("no".equals(m.getScarico_condensa_disponibile()))?"selezionato":""%>">
                        <input type="radio" name="scarico_condensa_disponibile" value="no" <%=("no".equals(m.getScarico_condensa_disponibile()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>No</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo">
                <label>Necessità di realizzazione o modifica scarichi</label>
                <div class="modulo-opzioni">
                    <label class="modulo-checkbox <%=("si".equals(m.getScarico_modifica()))?"selezionato":""%>">
                        <input type="radio" name="scarico_modifica" value="si" <%=("si".equals(m.getScarico_modifica()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>Sì</span>
                    </label>
                    <label class="modulo-checkbox <%=("no".equals(m.getScarico_modifica()))?"selezionato":""%>">
                        <input type="radio" name="scarico_modifica" value="no" <%=("no".equals(m.getScarico_modifica()))?"checked":""%> onchange="modifica_intervento_modulo(this);">
                        <span>No</span>
                    </label>
                </div>
            </div>
            <div class="modulo-campo modulo-campo-intero">
                <label for="scarico_note">Note</label>
                <textarea id="scarico_note" name="scarico_note" class="no_controllo" onchange="modifica_intervento_modulo(this);"><%=m.getScarico_note()%></textarea>
            </div>
            
            <div class="modulo-campo modulo-campo-intero">
                <label for="lavori_carico_cliente">Eventuali lavori a carico del cliente</label>
                <textarea id="lavori_carico_cliente" name="lavori_carico_cliente" class="no_controllo" onchange="modifica_intervento_modulo(this);"><%=m.getLavori_carico_cliente()%></textarea>
            </div>
        </div>
    </div>
</div>
