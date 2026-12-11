package beans;

import java.util.Arrays;
import java.util.LinkedHashMap;

public class InterventoModulo {

    public static final String TIPOLOGIA_ELETTRICO="elettrico";
    public static final String TIPOLOGIA_IDRAULICO="idraulico";

    private String id="";
    private String id_intervento="";
    private String tipologia="";
    private String ditta_incaricata="";
    private String nome_tecnico="";
    private String data_sopralluogo="";
    private String contatore_tipologia="";
    private double contatore_potenza=0;
    private String lavori_carico_cliente="";
    private String firma_tecnico="";
    private String firma_cliente="";
    private String tipologia_intervento="";
    private String tipologia_intervento_altro="";
    private String generatore_tipologia="";
    private String generatore_altro="";
    private String generatore_marca_modello="";
    private double generatore_potenza=0;
    private String distribuzione_tipologia="";
    private String distribuzione_altro="";
    private String accumulo_acs="";
    private double accumulo_capacita=0;
    private String produzione_acs="";
    private String produzione_acs_altro="";
    private String interna_posizione="";
    private String interna_posizione_altro="";
    private String interna_installazione="";
    private double interna_larghezza=0;
    private double interna_altezza=0;
    private double interna_profondita=0;
    private String interna_modifica_attacchi="";
    private String interna_note="";
    private String esterna_posizione="";
    private String esterna_posizione_altro="";
    private String esterna_installazione="";
    private String esterna_spazio_disponibile="";
    private double esterna_distanza=0;
    private String esterna_passaggio_tubazioni="";
    private String esterna_opere_murarie="";
    private String scarico_fumi_esistente="";
    private String scarico_fumi_tipologia="";
    private String scarico_fumi_altro="";
    private String scarico_fumi_riutilizzabile="";
    private String scarico_condensa_disponibile="";
    private String scarico_modifica="";
    private String scarico_note="";
    private int pannelli_quantita=0;
    private String pannelli_modello="";
    private int inverter_quantita=0;
    private String inverter_modello="";
    private String batteria="";
    private double batteria_potenza=0;
    private String ottimizzatori="";
    private String colonnina="";
    private String colonnina_modello="";
    private String abitazione_tipologia="";
    private String abitazione_tipologia_altro="";
    private int abitazione_piani=0;
    private double abitazione_altezza_grondaia=0;
    private String tetto_tipologia="";
    private String tetto_tipologia_altro="";
    private String copertura_tipologia="";
    private String copertura_tipologia_altro="";
    private String struttura_tipologia="";
    private String struttura_tipologia_altro="";
    private String copertura_guaina="";
    private String copertura_stato="";
    private String copertura_note="";
    private String sicurezza_tipologia="";
    private int sicurezza_cesta_giorni=0;
    private String sicurezza_cesta_su="";
    private String sicurezza_altro="";
    private String impianto_terra="";
    private String impianto_terra_sezione="";
    private String interruttore_generale_a_norma="";
    private String interruttore_generale_modello="";
    private String interruttore_generale_altro="";
    private double schema_enel_quadro_metri=0;
    private String schema_enel_quadro_sezione="";
    private double schema_quadro_inverter_metri=0;
    private double schema_inverter_pannelli_metri=0;
    private double punto_a_ohm=0;
    private String punto_a_sezione_cavo="";
    private double punto_b_ohm=0;
    private String punto_b_sezione_cavo="";
    private String contatore_m2="";
    private String contatore_m2_sezione_cavo="";
    private String impianto_note="";
    private String componenti_esistenti="";
    private int pannelli_esistenti_quantita=0;
    private String pannelli_esistenti_marca_modello="";
    private int inverter_esistente_quantita=0;
    private String inverter_esistente_marca_modello="";
    private int batteria_esistente_quantita=0;
    private String batteria_esistente_marca_modello="";
    private String posizione_inverter="";
    private String posizione_batteria="";
    private String posizione_colonnina="";
    private String calata_stringhe="";
    private String calata_stringhe_forare="";
    private String calata_stringhe_note="";
    private String internet_tipologia="";
    private String internet_wifi="";
    private String internet_note="";
    private String backup_tipologia="";
    private String backup_note="";
    private double contatore_potenza_esistente=0;
    private int stima_giorni_lavoro=0;
    private String data_creazione="";
    private String data_modifica="";
    private String checklist="";
    private String solare_termico_presente="";

    public InterventoModulo() {
    }

    @Override
    public String toString(){
        if(is_elettrico())
            return "Elettrico #"+id_intervento;

        if(is_idraulico())
            return "Idraulico #"+id_intervento;

        return "#"+id_intervento;
    }
    
    public String getId() {
        return id;
    }

    public void setId(String id) {
        this.id = id;
    }

    public String getId_intervento() {
        return id_intervento;
    }

    public void setId_intervento(String id_intervento) {
        this.id_intervento = id_intervento;
    }

    

    public String getTipologia() {
        return tipologia;
    }

    public void setTipologia(String tipologia) {
        this.tipologia=tipologia==null?"":tipologia;
    }

    public String getDitta_incaricata() {
        return ditta_incaricata;
    }

    public void setDitta_incaricata(String ditta_incaricata) {
        this.ditta_incaricata=ditta_incaricata==null?"":ditta_incaricata;
    }

    public String getNome_tecnico() {
        return nome_tecnico;
    }

    public void setNome_tecnico(String nome_tecnico) {
        this.nome_tecnico=nome_tecnico==null?"":nome_tecnico;
    }

    public String getData_sopralluogo() {
        return data_sopralluogo;
    }

    public void setData_sopralluogo(String data_sopralluogo) {
        this.data_sopralluogo=data_sopralluogo==null?"":data_sopralluogo;
    }

    public String getContatore_tipologia() {
        return contatore_tipologia;
    }

    public void setContatore_tipologia(String contatore_tipologia) {
        this.contatore_tipologia=contatore_tipologia==null?"":contatore_tipologia;
    }

    public double getContatore_potenza() {
        return contatore_potenza;
    }

    public void setContatore_potenza(double contatore_potenza) {
        this.contatore_potenza=contatore_potenza;
    }

    public String getLavori_carico_cliente() {
        return lavori_carico_cliente;
    }

    public void setLavori_carico_cliente(String lavori_carico_cliente) {
        this.lavori_carico_cliente=lavori_carico_cliente==null?"":lavori_carico_cliente;
    }

    public String getFirma_tecnico() {
        return firma_tecnico;
    }

    public void setFirma_tecnico(String firma_tecnico) {
        this.firma_tecnico=firma_tecnico==null?"":firma_tecnico;
    }

    public String getFirma_cliente() {
        return firma_cliente;
    }

    public void setFirma_cliente(String firma_cliente) {
        this.firma_cliente=firma_cliente==null?"":firma_cliente;
    }

    public String getTipologia_intervento() {
        return tipologia_intervento;
    }

    public void setTipologia_intervento(String tipologia_intervento) {
        this.tipologia_intervento=tipologia_intervento==null?"":tipologia_intervento;
    }

    public String getTipologia_intervento_altro() {
        return tipologia_intervento_altro;
    }

    public void setTipologia_intervento_altro(String tipologia_intervento_altro) {
        this.tipologia_intervento_altro=tipologia_intervento_altro==null?"":tipologia_intervento_altro;
    }

    public String getGeneratore_tipologia() {
        return generatore_tipologia;
    }

    public void setGeneratore_tipologia(String generatore_tipologia) {
        this.generatore_tipologia=generatore_tipologia==null?"":generatore_tipologia;
    }

    public String getGeneratore_altro() {
        return generatore_altro;
    }

    public void setGeneratore_altro(String generatore_altro) {
        this.generatore_altro=generatore_altro==null?"":generatore_altro;
    }

    public String getGeneratore_marca_modello() {
        return generatore_marca_modello;
    }

    public void setGeneratore_marca_modello(String generatore_marca_modello) {
        this.generatore_marca_modello=generatore_marca_modello==null?"":generatore_marca_modello;
    }

    public double getGeneratore_potenza() {
        return generatore_potenza;
    }

    public void setGeneratore_potenza(double generatore_potenza) {
        this.generatore_potenza=generatore_potenza;
    }

    public String getDistribuzione_tipologia() {
        return distribuzione_tipologia;
    }

    public void setDistribuzione_tipologia(String distribuzione_tipologia) {
        this.distribuzione_tipologia=distribuzione_tipologia==null?"":distribuzione_tipologia;
    }

    public String getDistribuzione_altro() {
        return distribuzione_altro;
    }

    public void setDistribuzione_altro(String distribuzione_altro) {
        this.distribuzione_altro=distribuzione_altro==null?"":distribuzione_altro;
    }

    public String getAccumulo_acs() {
        return accumulo_acs;
    }

    public void setAccumulo_acs(String accumulo_acs) {
        this.accumulo_acs=accumulo_acs==null?"":accumulo_acs;
    }

    public double getAccumulo_capacita() {
        return accumulo_capacita;
    }

    public void setAccumulo_capacita(double accumulo_capacita) {
        this.accumulo_capacita=accumulo_capacita;
    }

    public String getProduzione_acs() {
        return produzione_acs;
    }

    public void setProduzione_acs(String produzione_acs) {
        this.produzione_acs=produzione_acs==null?"":produzione_acs;
    }

    public String getProduzione_acs_altro() {
        return produzione_acs_altro;
    }

    public void setProduzione_acs_altro(String produzione_acs_altro) {
        this.produzione_acs_altro=produzione_acs_altro==null?"":produzione_acs_altro;
    }

    public String getInterna_posizione() {
        return interna_posizione;
    }

    public void setInterna_posizione(String interna_posizione) {
        this.interna_posizione=interna_posizione==null?"":interna_posizione;
    }

    public String getInterna_posizione_altro() {
        return interna_posizione_altro;
    }

    public void setInterna_posizione_altro(String interna_posizione_altro) {
        this.interna_posizione_altro=interna_posizione_altro==null?"":interna_posizione_altro;
    }

    public String getInterna_installazione() {
        return interna_installazione;
    }

    public void setInterna_installazione(String interna_installazione) {
        this.interna_installazione=interna_installazione==null?"":interna_installazione;
    }

    public double getInterna_larghezza() {
        return interna_larghezza;
    }

    public void setInterna_larghezza(double interna_larghezza) {
        this.interna_larghezza=interna_larghezza;
    }

    public double getInterna_altezza() {
        return interna_altezza;
    }

    public void setInterna_altezza(double interna_altezza) {
        this.interna_altezza=interna_altezza;
    }

    public double getInterna_profondita() {
        return interna_profondita;
    }

    public void setInterna_profondita(double interna_profondita) {
        this.interna_profondita=interna_profondita;
    }

    public String getInterna_modifica_attacchi() {
        return interna_modifica_attacchi;
    }

    public void setInterna_modifica_attacchi(String interna_modifica_attacchi) {
        this.interna_modifica_attacchi=interna_modifica_attacchi==null?"":interna_modifica_attacchi;
    }

    public String getInterna_note() {
        return interna_note;
    }

    public void setInterna_note(String interna_note) {
        this.interna_note=interna_note==null?"":interna_note;
    }

    public String getEsterna_posizione() {
        return esterna_posizione;
    }

    public void setEsterna_posizione(String esterna_posizione) {
        this.esterna_posizione=esterna_posizione==null?"":esterna_posizione;
    }

    public String getEsterna_posizione_altro() {
        return esterna_posizione_altro;
    }

    public void setEsterna_posizione_altro(String esterna_posizione_altro) {
        this.esterna_posizione_altro=esterna_posizione_altro==null?"":esterna_posizione_altro;
    }

    public String getEsterna_installazione() {
        return esterna_installazione;
    }

    public void setEsterna_installazione(String esterna_installazione) {
        this.esterna_installazione=esterna_installazione==null?"":esterna_installazione;
    }

    public String getEsterna_spazio_disponibile() {
        return esterna_spazio_disponibile;
    }

    public void setEsterna_spazio_disponibile(String esterna_spazio_disponibile) {
        this.esterna_spazio_disponibile=esterna_spazio_disponibile==null?"":esterna_spazio_disponibile;
    }

    public double getEsterna_distanza() {
        return esterna_distanza;
    }

    public void setEsterna_distanza(double esterna_distanza) {
        this.esterna_distanza=esterna_distanza;
    }

    public String getEsterna_passaggio_tubazioni() {
        return esterna_passaggio_tubazioni;
    }

    public void setEsterna_passaggio_tubazioni(String esterna_passaggio_tubazioni) {
        this.esterna_passaggio_tubazioni=esterna_passaggio_tubazioni==null?"":esterna_passaggio_tubazioni;
    }

    public String getEsterna_opere_murarie() {
        return esterna_opere_murarie;
    }

    public void setEsterna_opere_murarie(String esterna_opere_murarie) {
        this.esterna_opere_murarie=esterna_opere_murarie==null?"":esterna_opere_murarie;
    }

    public String getScarico_fumi_esistente() {
        return scarico_fumi_esistente;
    }

    public void setScarico_fumi_esistente(String scarico_fumi_esistente) {
        this.scarico_fumi_esistente=scarico_fumi_esistente==null?"":scarico_fumi_esistente;
    }

    public String getScarico_fumi_tipologia() {
        return scarico_fumi_tipologia;
    }

    public void setScarico_fumi_tipologia(String scarico_fumi_tipologia) {
        this.scarico_fumi_tipologia=scarico_fumi_tipologia==null?"":scarico_fumi_tipologia;
    }

    public String getScarico_fumi_altro() {
        return scarico_fumi_altro;
    }

    public void setScarico_fumi_altro(String scarico_fumi_altro) {
        this.scarico_fumi_altro=scarico_fumi_altro==null?"":scarico_fumi_altro;
    }

    public String getScarico_fumi_riutilizzabile() {
        return scarico_fumi_riutilizzabile;
    }

    public void setScarico_fumi_riutilizzabile(String scarico_fumi_riutilizzabile) {
        this.scarico_fumi_riutilizzabile=scarico_fumi_riutilizzabile==null?"":scarico_fumi_riutilizzabile;
    }

    public String getScarico_condensa_disponibile() {
        return scarico_condensa_disponibile;
    }

    public void setScarico_condensa_disponibile(String scarico_condensa_disponibile) {
        this.scarico_condensa_disponibile=scarico_condensa_disponibile==null?"":scarico_condensa_disponibile;
    }

    public String getScarico_modifica() {
        return scarico_modifica;
    }

    public void setScarico_modifica(String scarico_modifica) {
        this.scarico_modifica=scarico_modifica==null?"":scarico_modifica;
    }

    public String getScarico_note() {
        return scarico_note;
    }

    public void setScarico_note(String scarico_note) {
        this.scarico_note=scarico_note==null?"":scarico_note;
    }

    public int getPannelli_quantita() {
        return pannelli_quantita;
    }

    public void setPannelli_quantita(int pannelli_quantita) {
        this.pannelli_quantita=pannelli_quantita;
    }

    public String getPannelli_modello() {
        return pannelli_modello;
    }

    public void setPannelli_modello(String pannelli_modello) {
        this.pannelli_modello=pannelli_modello==null?"":pannelli_modello;
    }

    public int getInverter_quantita() {
        return inverter_quantita;
    }

    public void setInverter_quantita(int inverter_quantita) {
        this.inverter_quantita=inverter_quantita;
    }

    public String getInverter_modello() {
        return inverter_modello;
    }

    public void setInverter_modello(String inverter_modello) {
        this.inverter_modello=inverter_modello==null?"":inverter_modello;
    }

    public String getBatteria() {
        return batteria;
    }

    public void setBatteria(String batteria) {
        this.batteria=batteria==null?"":batteria;
    }

    public double getBatteria_potenza() {
        return batteria_potenza;
    }

    public void setBatteria_potenza(double batteria_potenza) {
        this.batteria_potenza=batteria_potenza;
    }

    public String getOttimizzatori() {
        return ottimizzatori;
    }

    public void setOttimizzatori(String ottimizzatori) {
        this.ottimizzatori=ottimizzatori==null?"":ottimizzatori;
    }

    public String getColonnina() {
        return colonnina;
    }

    public void setColonnina(String colonnina) {
        this.colonnina=colonnina==null?"":colonnina;
    }

    public String getColonnina_modello() {
        return colonnina_modello;
    }

    public void setColonnina_modello(String colonnina_modello) {
        this.colonnina_modello=colonnina_modello==null?"":colonnina_modello;
    }

    public String getAbitazione_tipologia() {
        return abitazione_tipologia;
    }

    public void setAbitazione_tipologia(String abitazione_tipologia) {
        this.abitazione_tipologia=abitazione_tipologia==null?"":abitazione_tipologia;
    }

    public String getAbitazione_tipologia_altro() {
        return abitazione_tipologia_altro;
    }

    public void setAbitazione_tipologia_altro(String abitazione_tipologia_altro) {
        this.abitazione_tipologia_altro=abitazione_tipologia_altro==null?"":abitazione_tipologia_altro;
    }

    public int getAbitazione_piani() {
        return abitazione_piani;
    }

    public void setAbitazione_piani(int abitazione_piani) {
        this.abitazione_piani=abitazione_piani;
    }

    public double getAbitazione_altezza_grondaia() {
        return abitazione_altezza_grondaia;
    }

    public void setAbitazione_altezza_grondaia(double abitazione_altezza_grondaia) {
        this.abitazione_altezza_grondaia=abitazione_altezza_grondaia;
    }

    public String getTetto_tipologia() {
        return tetto_tipologia;
    }

    public void setTetto_tipologia(String tetto_tipologia) {
        this.tetto_tipologia=tetto_tipologia==null?"":tetto_tipologia;
    }

    public String getTetto_tipologia_altro() {
        return tetto_tipologia_altro;
    }

    public void setTetto_tipologia_altro(String tetto_tipologia_altro) {
        this.tetto_tipologia_altro=tetto_tipologia_altro==null?"":tetto_tipologia_altro;
    }

    public String getCopertura_tipologia() {
        return copertura_tipologia;
    }

    public void setCopertura_tipologia(String copertura_tipologia) {
        this.copertura_tipologia=copertura_tipologia==null?"":copertura_tipologia;
    }

    public String getCopertura_tipologia_altro() {
        return copertura_tipologia_altro;
    }

    public void setCopertura_tipologia_altro(String copertura_tipologia_altro) {
        this.copertura_tipologia_altro=copertura_tipologia_altro==null?"":copertura_tipologia_altro;
    }

    public String getStruttura_tipologia() {
        return struttura_tipologia;
    }

    public void setStruttura_tipologia(String struttura_tipologia) {
        this.struttura_tipologia=struttura_tipologia==null?"":struttura_tipologia;
    }

    public String getStruttura_tipologia_altro() {
        return struttura_tipologia_altro;
    }

    public void setStruttura_tipologia_altro(String struttura_tipologia_altro) {
        this.struttura_tipologia_altro=struttura_tipologia_altro==null?"":struttura_tipologia_altro;
    }

    public String getCopertura_guaina() {
        return copertura_guaina;
    }

    public void setCopertura_guaina(String copertura_guaina) {
        this.copertura_guaina=copertura_guaina==null?"":copertura_guaina;
    }

    public String getCopertura_stato() {
        return copertura_stato;
    }

    public void setCopertura_stato(String copertura_stato) {
        this.copertura_stato=copertura_stato==null?"":copertura_stato;
    }

    public String getCopertura_note() {
        return copertura_note;
    }

    public void setCopertura_note(String copertura_note) {
        this.copertura_note=copertura_note==null?"":copertura_note;
    }

    public String getSicurezza_tipologia() {
        return sicurezza_tipologia;
    }

    public void setSicurezza_tipologia(String sicurezza_tipologia) {
        this.sicurezza_tipologia=sicurezza_tipologia==null?"":sicurezza_tipologia;
    }

    public int getSicurezza_cesta_giorni() {
        return sicurezza_cesta_giorni;
    }

    public void setSicurezza_cesta_giorni(int sicurezza_cesta_giorni) {
        this.sicurezza_cesta_giorni=sicurezza_cesta_giorni;
    }

    public String getSicurezza_cesta_su() {
        return sicurezza_cesta_su;
    }

    public void setSicurezza_cesta_su(String sicurezza_cesta_su) {
        this.sicurezza_cesta_su=sicurezza_cesta_su==null?"":sicurezza_cesta_su;
    }

    public String getSicurezza_altro() {
        return sicurezza_altro;
    }

    public void setSicurezza_altro(String sicurezza_altro) {
        this.sicurezza_altro=sicurezza_altro==null?"":sicurezza_altro;
    }

    public String getImpianto_terra() {
        return impianto_terra;
    }

    public void setImpianto_terra(String impianto_terra) {
        this.impianto_terra=impianto_terra==null?"":impianto_terra;
    }

    public String getImpianto_terra_sezione() {
        return impianto_terra_sezione;
    }

    public void setImpianto_terra_sezione(String impianto_terra_sezione) {
        this.impianto_terra_sezione=impianto_terra_sezione==null?"":impianto_terra_sezione;
    }

    public String getInterruttore_generale_a_norma() {
        return interruttore_generale_a_norma;
    }

    public void setInterruttore_generale_a_norma(String interruttore_generale_a_norma) {
        this.interruttore_generale_a_norma=interruttore_generale_a_norma==null?"":interruttore_generale_a_norma;
    }

    public String getInterruttore_generale_modello() {
        return interruttore_generale_modello;
    }

    public void setInterruttore_generale_modello(String interruttore_generale_modello) {
        this.interruttore_generale_modello=interruttore_generale_modello==null?"":interruttore_generale_modello;
    }

    public String getInterruttore_generale_altro() {
        return interruttore_generale_altro;
    }

    public void setInterruttore_generale_altro(String interruttore_generale_altro) {
        this.interruttore_generale_altro=interruttore_generale_altro==null?"":interruttore_generale_altro;
    }

    public double getSchema_enel_quadro_metri() {
        return schema_enel_quadro_metri;
    }

    public void setSchema_enel_quadro_metri(double schema_enel_quadro_metri) {
        this.schema_enel_quadro_metri=schema_enel_quadro_metri;
    }

    public String getSchema_enel_quadro_sezione() {
        return schema_enel_quadro_sezione;
    }

    public void setSchema_enel_quadro_sezione(String schema_enel_quadro_sezione) {
        this.schema_enel_quadro_sezione=schema_enel_quadro_sezione==null?"":schema_enel_quadro_sezione;
    }

    public double getSchema_quadro_inverter_metri() {
        return schema_quadro_inverter_metri;
    }

    public void setSchema_quadro_inverter_metri(double schema_quadro_inverter_metri) {
        this.schema_quadro_inverter_metri=schema_quadro_inverter_metri;
    }

    public double getSchema_inverter_pannelli_metri() {
        return schema_inverter_pannelli_metri;
    }

    public void setSchema_inverter_pannelli_metri(double schema_inverter_pannelli_metri) {
        this.schema_inverter_pannelli_metri=schema_inverter_pannelli_metri;
    }

    public double getPunto_a_ohm() {
        return punto_a_ohm;
    }

    public void setPunto_a_ohm(double punto_a_ohm) {
        this.punto_a_ohm=punto_a_ohm;
    }

    public String getPunto_a_sezione_cavo() {
        return punto_a_sezione_cavo;
    }

    public void setPunto_a_sezione_cavo(String punto_a_sezione_cavo) {
        this.punto_a_sezione_cavo=punto_a_sezione_cavo==null?"":punto_a_sezione_cavo;
    }

    public double getPunto_b_ohm() {
        return punto_b_ohm;
    }

    public void setPunto_b_ohm(double punto_b_ohm) {
        this.punto_b_ohm=punto_b_ohm;
    }

    public String getPunto_b_sezione_cavo() {
        return punto_b_sezione_cavo;
    }

    public void setPunto_b_sezione_cavo(String punto_b_sezione_cavo) {
        this.punto_b_sezione_cavo=punto_b_sezione_cavo==null?"":punto_b_sezione_cavo;
    }

    public String getContatore_m2() {
        return contatore_m2;
    }

    public void setContatore_m2(String contatore_m2) {
        this.contatore_m2=contatore_m2==null?"":contatore_m2;
    }

    public String getContatore_m2_sezione_cavo() {
        return contatore_m2_sezione_cavo;
    }

    public void setContatore_m2_sezione_cavo(String contatore_m2_sezione_cavo) {
        this.contatore_m2_sezione_cavo=contatore_m2_sezione_cavo==null?"":contatore_m2_sezione_cavo;
    }

    public String getImpianto_note() {
        return impianto_note;
    }

    public void setImpianto_note(String impianto_note) {
        this.impianto_note=impianto_note==null?"":impianto_note;
    }

    public String getComponenti_esistenti() {
        return componenti_esistenti;
    }

    public void setComponenti_esistenti(String componenti_esistenti) {
        this.componenti_esistenti=componenti_esistenti==null?"":componenti_esistenti;
    }

    public int getPannelli_esistenti_quantita() {
        return pannelli_esistenti_quantita;
    }

    public void setPannelli_esistenti_quantita(int pannelli_esistenti_quantita) {
        this.pannelli_esistenti_quantita=pannelli_esistenti_quantita;
    }

    public String getPannelli_esistenti_marca_modello() {
        return pannelli_esistenti_marca_modello;
    }

    public void setPannelli_esistenti_marca_modello(String pannelli_esistenti_marca_modello) {
        this.pannelli_esistenti_marca_modello=pannelli_esistenti_marca_modello==null?"":pannelli_esistenti_marca_modello;
    }

    public int getInverter_esistente_quantita() {
        return inverter_esistente_quantita;
    }

    public void setInverter_esistente_quantita(int inverter_esistente_quantita) {
        this.inverter_esistente_quantita=inverter_esistente_quantita;
    }

    public String getInverter_esistente_marca_modello() {
        return inverter_esistente_marca_modello;
    }

    public void setInverter_esistente_marca_modello(String inverter_esistente_marca_modello) {
        this.inverter_esistente_marca_modello=inverter_esistente_marca_modello==null?"":inverter_esistente_marca_modello;
    }

    public int getBatteria_esistente_quantita() {
        return batteria_esistente_quantita;
    }

    public void setBatteria_esistente_quantita(int batteria_esistente_quantita) {
        this.batteria_esistente_quantita=batteria_esistente_quantita;
    }

    public String getBatteria_esistente_marca_modello() {
        return batteria_esistente_marca_modello;
    }

    public void setBatteria_esistente_marca_modello(String batteria_esistente_marca_modello) {
        this.batteria_esistente_marca_modello=batteria_esistente_marca_modello==null?"":batteria_esistente_marca_modello;
    }

    public String getPosizione_inverter() {
        return posizione_inverter;
    }

    public void setPosizione_inverter(String posizione_inverter) {
        this.posizione_inverter=posizione_inverter==null?"":posizione_inverter;
    }

    public String getPosizione_batteria() {
        return posizione_batteria;
    }

    public void setPosizione_batteria(String posizione_batteria) {
        this.posizione_batteria=posizione_batteria==null?"":posizione_batteria;
    }

    public String getPosizione_colonnina() {
        return posizione_colonnina;
    }

    public void setPosizione_colonnina(String posizione_colonnina) {
        this.posizione_colonnina=posizione_colonnina==null?"":posizione_colonnina;
    }

    public String getCalata_stringhe() {
        return calata_stringhe;
    }

    public void setCalata_stringhe(String calata_stringhe) {
        this.calata_stringhe=calata_stringhe==null?"":calata_stringhe;
    }

    public String getCalata_stringhe_forare() {
        return calata_stringhe_forare;
    }

    public void setCalata_stringhe_forare(String calata_stringhe_forare) {
        this.calata_stringhe_forare=calata_stringhe_forare==null?"":calata_stringhe_forare;
    }

    public String getCalata_stringhe_note() {
        return calata_stringhe_note;
    }

    public void setCalata_stringhe_note(String calata_stringhe_note) {
        this.calata_stringhe_note=calata_stringhe_note==null?"":calata_stringhe_note;
    }

    public String getInternet_tipologia() {
        return internet_tipologia;
    }

    public void setInternet_tipologia(String internet_tipologia) {
        this.internet_tipologia=internet_tipologia==null?"":internet_tipologia;
    }

    public String getInternet_wifi() {
        return internet_wifi;
    }

    public void setInternet_wifi(String internet_wifi) {
        this.internet_wifi=internet_wifi==null?"":internet_wifi;
    }

    public String getInternet_note() {
        return internet_note;
    }

    public void setInternet_note(String internet_note) {
        this.internet_note=internet_note==null?"":internet_note;
    }

    public String getBackup_tipologia() {
        return backup_tipologia;
    }

    public void setBackup_tipologia(String backup_tipologia) {
        this.backup_tipologia=backup_tipologia==null?"":backup_tipologia;
    }

    public String getBackup_note() {
        return backup_note;
    }

    public void setBackup_note(String backup_note) {
        this.backup_note=backup_note==null?"":backup_note;
    }

    public double getContatore_potenza_esistente() {
        return contatore_potenza_esistente;
    }

    public void setContatore_potenza_esistente(double contatore_potenza_esistente) {
        this.contatore_potenza_esistente=contatore_potenza_esistente;
    }

    public int getStima_giorni_lavoro() {
        return stima_giorni_lavoro;
    }

    public void setStima_giorni_lavoro(int stima_giorni_lavoro) {
        this.stima_giorni_lavoro=stima_giorni_lavoro;
    }

    public String getData_creazione() {
        return data_creazione;
    }

    public void setData_creazione(String data_creazione) {
        this.data_creazione=data_creazione==null?"":data_creazione;
    }

    public String getData_modifica() {
        return data_modifica;
    }

    public void setData_modifica(String data_modifica) {
        this.data_modifica=data_modifica==null?"":data_modifica;
    }

    public String getChecklist() {
        return checklist;
    }

    public void setChecklist(String checklist) {
        this.checklist=checklist==null?"":checklist;
    }

    public String getSolare_termico_presente() {
        return solare_termico_presente;
    }

    public void setSolare_termico_presente(String solare_termico_presente) {
        this.solare_termico_presente=solare_termico_presente==null?"":solare_termico_presente;
    }

    public boolean is_elettrico(){
        return TIPOLOGIA_ELETTRICO.equalsIgnoreCase(tipologia);
    }

    public boolean is_idraulico(){
        return TIPOLOGIA_IDRAULICO.equalsIgnoreCase(tipologia);
    }
    
    public boolean is_generico(){
        return tipologia==null || tipologia.trim().isEmpty();
    }

    public static boolean is_selezionato(String campo,String valore){
        return campo!=null && valore!=null && !valore.isEmpty() && Arrays.asList(campo.split(",")).contains(valore);
    }

    public boolean is_checklist_selezionata(String valore){
        return is_selezionato(checklist,valore);
    }

    public static LinkedHashMap<String,String> get_checklist(String tipologia){
        LinkedHashMap<String,String> elenco=new LinkedHashMap<>();

        if(TIPOLOGIA_IDRAULICO.equalsIgnoreCase(tipologia)){
            elenco.put("modulo_firmato","Compilare modulo sopralluogo con firma cliente alla pagina finale");
            elenco.put("foto_generatore","Fotografia generatore esistente");
            elenco.put("foto_locali_installazione","Fotografia locale di installazione unità interna ed esterna");
            elenco.put("foto_seriale_caldaia","Fotografia seriale caldaia esistente");
            elenco.put("foto_seriale_pdc_boiler","Fotografia seriale pompa di calore o boiler ACS esistente (se presente)");
            elenco.put("foto_quadri_elettrici","Fotografia quadri elettrici dedicati alla parte idraulica");
            elenco.put("misure_locale_caldaia","Misure locale caldaia o, se presente caldaia a incasso, misure della cassa");
            elenco.put("verifica_solare_termico","Verificare presenza solare termico");
            elenco.put("rispetto_disposizioni_cliente","Non anticipare valutazioni definitive su problemi installativi, impedimenti, costi extra o date di installazione al cliente; segnalare tempestivamente eventuali rischi");
            elenco.put("invio_documentazione","Inviare via email all’ufficio Bioenergia foto, modulo compilato, informazioni, osservazioni, lavori da fare ed eventuali costi extra dettagliati");
        }else if(TIPOLOGIA_ELETTRICO.equalsIgnoreCase(tipologia)){
            elenco.put("modulo_firmato","Compilare modulo sopralluogo con firma cliente alla pagina finale");
            elenco.put("foto_abitazione","Fare foto ai quattro lati abitazione e dintorni (ostacoli, alberi, palazzi vicini, spazi per accesso, ecc.)");
            elenco.put("foto_quadri_elettrici","Fare foto d’insieme ai quadri elettrici esistenti e in dettaglio ai componenti");
            elenco.put("foto_contatori","Fare foto al posizionamento contatore E-Distribuzione ed eventuale contatore FTV già presente (M2)");
            elenco.put("foto_impedenza","Fare foto alle misure di impedenza (se richiesto per Tesla)");
            elenco.put("foto_inverter_batterie","Fare foto ad eventuali inverter o batterie esistenti e alle rispettive etichette con seriali e dettagli prodotto");
            elenco.put("rilievo_tetto","Eseguire il rilievo su tetto con misure di tutte le falde disponibili, indicando con precisione distanze, camini, sfiati, antenne e ostacoli vari");
            elenco.put("foto_guaina","Sollevare e fotografare sotto tegola/coppo per presenza guaina");
            elenco.put("foto_copertura","Fare foto ed eventuali video della copertura di ogni falda misurata e di eventuali ostacoli");
            elenco.put("foto_pannelli_esistenti","Foto di eventuali pannelli esistenti sia in panoramica che etichetta sul retro per marca e modello");
            elenco.put("verifica_internet","Controllare tipo connessione internet esistente, segnale disponibile 2.4 GHz o misto (5 + 2.4) e potenza/intensità");
            elenco.put("rispetto_disposizioni_cliente","Non anticipare valutazioni definitive su impedimenti installativi, necessità di lamiera o rifacimento tetto, costi extra o date di installazione; segnalare tempestivamente eventuali rischi");
            elenco.put("invio_documentazione","Inviare via email all’ufficio Bioenergia foto, modulo compilato, informazioni, osservazioni, lavori da fare ed eventuali costi extra dettagliati");
        }

        return elenco;
    }
    

    public LinkedHashMap<String,String> get_checklist(){
        return get_checklist(tipologia);
    }

    public int get_checklist_totale(){
        return get_checklist().size();
    }

    public int get_checklist_completate(){
        int completate=0;
        for(String valore:get_checklist().keySet()){
            if(is_checklist_selezionata(valore)){
                if("verifica_solare_termico".equals(valore) && !("si".equals(solare_termico_presente) || "no".equals(solare_termico_presente))) continue;
                completate++;
            }
        }
        return completate;
    }

    public int get_checklist_percentuale(){
        int totale=get_checklist_totale();
        return totale==0?0:(int)Math.round(get_checklist_completate()*100.0/totale);
    }

    public boolean is_checklist_completata(){
        int totale=get_checklist_totale();
        return totale>0 && get_checklist_completate()==totale;
    }
}
