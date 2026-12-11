package beans;

import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import utility.Utility;

public class Intervento {
    
    public static String tipologia_ticket="TICKET";
    public static String tipologia_sopralluogo="SOPRALLUOGO";
    
    public static String sottotipologia_elettrico="ELETTRICO";
    public static String sottotipologia_idraulico="IDRAULICO";
    public static String sottotipologia_clima="CLIMA";
    
    public static String id_situazione_iniziale="20";
    public static String id_situazione_inizio_lavoro="23";
    public static String id_situazione_fine_lavoro="25";
    public static String id_situazione_sospeso="24";
    
    private String id="";
    private String id_modulo_generico="";
    private String id_modulo_elettrico="";
    private String id_modulo_idraulico="";
    
    private String tipologia="TICKET";
    private String sottotipologia="";
    private String id_soggetto="";
    private String id_contratto="";
    private String id_preventivo="";
    private String id_autore="";
    private String id_situazione="";
    private String titolo="";
    private String descrizione="";
    private String intestatario="";
    private String referente="";
    private String indirizzo="";
    private String cap="";
    private String comune="";
    private String telefono="";
    private String cellulare="";
    private String provincia="";
    private String email="";

    private String data_creazione="";
    private String data_programmata="";
    private String data_inizio="";
    private String data_fine="";

    private String priorita="NORMALE";
    private String lavorazione="";
    private String note_interne="";
    private String note="";
    private String esito="";
    private String firma_cliente="";
    private String firma_cliente_data_ora="";

    // Campi aggiuntivi recuperati tramite JOIN
    private String situazione_valore="";
    private String situazione_colore="";
    private String tecnici_nome="";
    private String ditte_incaricate="";

    // Elenco dinamico dei tecnici assegnati
    private ArrayList<InterventoTecnico> tecnici=new ArrayList<>();

    public Intervento() {
    }
  
    @Override
    public String toString(){
        String testo=is_sopralluogo()?"Sopralluogo":"Ticket";

        if(is_sopralluogo() && sottotipologia!=null && !sottotipologia.trim().equals(""))
            testo+=" "+sottotipologia.trim().toLowerCase();

        if(id!=null && !id.equals(""))
            testo+=" #"+id;

        return testo;
    }

    // =========================================================
    // GETTER E SETTER
    // =========================================================

    public String getId() { return id; }
    public void setId(String id) { this.id=id; }

    public String getId_modulo_elettrico() {
        return id_modulo_elettrico;
    }

    public void setId_modulo_elettrico(String id_modulo_elettrico) {
        this.id_modulo_elettrico = id_modulo_elettrico;
    }

    public String getId_modulo_idraulico() {
        return id_modulo_idraulico;
    }

    public void setId_modulo_idraulico(String id_modulo_idraulico) {
        this.id_modulo_idraulico = id_modulo_idraulico;
    }

    public String getId_modulo_generico() {
        return id_modulo_generico;
    }

    public void setId_modulo_generico(String id_modulo_generico) {
        this.id_modulo_generico = id_modulo_generico;
    }

    public String getId_intervento_modulo(){
        if(is_modulo_elettrico_presente())
            return id_modulo_elettrico;

        if(is_modulo_idraulico_presente())
            return id_modulo_idraulico;

        if(is_modulo_generico_presente())
            return id_modulo_generico;

        return "";
    }
    public boolean is_modulo_presente(){
        return !getId_intervento_modulo().equals("");
    }
    
    public String getTipologia() { return tipologia; }
    public void setTipologia(String tipologia) { this.tipologia=tipologia; }

    public String getSottotipologia() { return sottotipologia; }
    public void setSottotipologia(String sottotipologia) { this.sottotipologia=sottotipologia; }

    public String getId_soggetto() { return id_soggetto; }
    public void setId_soggetto(String id_soggetto) { this.id_soggetto=id_soggetto; }

    public String getId_contratto() { return id_contratto; }
    public void setId_contratto(String id_contratto) { this.id_contratto=id_contratto; }

    public String getId_preventivo() { return id_preventivo; }
    public void setId_preventivo(String id_preventivo) { this.id_preventivo=id_preventivo; }

    public String getId_autore() { return id_autore; }
    public void setId_autore(String id_autore) { this.id_autore=id_autore; }

    public String getId_situazione() { return id_situazione; }
    public void setId_situazione(String id_situazione) { this.id_situazione=id_situazione; }

    public String getTitolo() { return titolo; }
    public void setTitolo(String titolo) { this.titolo=titolo; }

    public String getDescrizione() { return descrizione; }
    public void setDescrizione(String descrizione) { this.descrizione=descrizione; }

    public String getIntestatario() { return intestatario; }
    public void setIntestatario(String intestatario) { this.intestatario=intestatario; }

    public String getReferente() {return referente;}
    public void setReferente(String referente) {this.referente = referente;}
    
    public String getIndirizzo() { return indirizzo; }
    public void setIndirizzo(String indirizzo) { this.indirizzo=indirizzo; }

    public String getCap() { return cap; }
    public void setCap(String cap) { this.cap=cap; }

    public String getComune() { return comune; }
    public void setComune(String comune) { this.comune=comune; }

    public String getTelefono() { return telefono; }
    public void setTelefono(String telefono) { this.telefono=telefono; }

    public String getProvincia() { return provincia; }
    public void setProvincia(String provincia) { this.provincia=provincia; }

    public String getEmail() { return email; }
    public void setEmail(String email) { this.email=email; }
    
    public String getCellulare() { return cellulare; }
    public void setCellulare(String cellulare) { this.cellulare=cellulare; }

    public String getFirma_cliente_data_ora() {
        return firma_cliente_data_ora;
    }

    public void setFirma_cliente_data_ora(String firma_cliente_data_ora) {
        this.firma_cliente_data_ora = firma_cliente_data_ora;
    }
    
    

    // =========================================================
    // DATE
    // =========================================================

    public String getData_creazione() { return data_creazione; }
    public void setData_creazione(String data_creazione) { this.data_creazione=data_creazione; }
    public String getData_creazioneit() { return Utility.converti_datetime_formato_it(data_creazione); }

    public String getData_programmata() { return data_programmata; }
    public void setData_programmata(String data_programmata) { this.data_programmata=data_programmata; }
    public String getData_programmatait() { return Utility.converti_datetime_formato_it(data_programmata); }

    public String getData_inizio() { return data_inizio; }
    public void setData_inizio(String data_inizio) { this.data_inizio=data_inizio; }
    public String getData_inizioit() { return Utility.converti_datetime_formato_it(data_inizio); }

    public String getData_fine() { return data_fine; }
    public void setData_fine(String data_fine) { this.data_fine=data_fine; }
    public String getData_fineit() { return Utility.converti_datetime_formato_it(data_fine); }

    // =========================================================
    // ALTRI CAMPI
    // =========================================================

    public String getPriorita() { return priorita; }
    public void setPriorita(String priorita) { this.priorita=priorita; }

    public String getLavorazione() { return lavorazione; }
    public void setLavorazione(String lavorazione) { this.lavorazione=lavorazione; }

    public String getNote_interne() { return note_interne; }
    public void setNote_interne(String note_interne) { this.note_interne=note_interne; }

    public String getNote() { return note; }
    public void setNote(String note) { this.note=note; }

    public String getEsito() { return esito; }
    public void setEsito(String esito) { this.esito=esito; }

    public String getFirma_cliente() { return firma_cliente; }
    public void setFirma_cliente(String firma_cliente) { this.firma_cliente=firma_cliente; }

    // =========================================================
    // CAMPI JOIN
    // =========================================================

    public String getSituazione_nome() { return situazione_valore; }
    public void setSituazione_nome(String situazione_nome) { this.situazione_valore=situazione_nome; }

    public String getSituazione_colore() { return situazione_colore; }
    public void setSituazione_colore(String situazione_colore) { this.situazione_colore=situazione_colore; }

    public String getTecnici_nome() { return tecnici_nome; }
    public void setTecnici_nome(String tecnici_nome) { this.tecnici_nome=tecnici_nome; }

    public String getDitte_incaricate() {
        return ditte_incaricate;
    }

    public void setDitte_incaricate(String ditte_incaricate) {
        this.ditte_incaricate = ditte_incaricate;
    }
    
    

    // =========================================================
    // TECNICI ASSEGNATI
    // =========================================================

    public ArrayList<InterventoTecnico> getTecnici() { return tecnici; }
    public void setTecnici(ArrayList<InterventoTecnico> tecnici) { this.tecnici=tecnici==null?new ArrayList<InterventoTecnico>():tecnici; }

    public boolean is_assegnato() {
        return (tecnici!=null && !tecnici.isEmpty()) || !tecnici_nome.isEmpty();
    }

    // =========================================================
    // METODI DI UTILITA'
    // =========================================================

    public boolean is_ticket() {
        return tipologia_ticket.equalsIgnoreCase(tipologia);
    }

    public boolean is_sopralluogo() {
        return tipologia_sopralluogo.equalsIgnoreCase(tipologia);
    }

    public boolean is_elettrico() {
        return sottotipologia_elettrico.equalsIgnoreCase(sottotipologia);
    }

    public boolean is_idraulico() {
        return sottotipologia_idraulico.equalsIgnoreCase(sottotipologia);
    }

    public boolean is_clima() {
        return sottotipologia_clima.equalsIgnoreCase(sottotipologia);
    }
    
    public boolean is_modulo_elettrico_presente(){
        return !id_modulo_elettrico.equals("");
    }

    public boolean is_modulo_idraulico_presente(){
        return !id_modulo_idraulico.equals("");
    }
    
    public boolean is_modulo_generico_presente(){
        return !id_modulo_generico.equals("");
    }
}