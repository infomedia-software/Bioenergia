
package gestioneDB;

import beans.Intervento;
import beans.InterventoModulo;
import beans.InterventoTecnico;
import connection.ConnectionPoolException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;
import java.util.ArrayList;
import utility.Utility;
import utility.GestioneErrori;

public class GestioneIntervento {

    private static GestioneIntervento istanza;

    public static GestioneIntervento getIstanza() {
        if(istanza==null) {
            istanza=new GestioneIntervento();
        }
        return istanza;
    }

    // =========================================================
    // RECUPERO INTERVENTO
    // =========================================================

    public Intervento get_intervento(String id_intervento) {

        Intervento toReturn=null;

        ArrayList<Intervento> temp=ricerca_intervento("intervento.id="+Utility.is_null(id_intervento),"",-1);

        if(temp.size()==1) {
            toReturn=temp.get(0);
            toReturn.setTecnici(get_tecnici_intervento(id_intervento));
        }

        return toReturn;
    }

    // =========================================================
    // RICERCA INTERVENTI
    // =========================================================

    public ArrayList<Intervento> ricerca_intervento(String query_input,String ordinamento,int offset) {

        ArrayList<Intervento> toReturn=new ArrayList<Intervento>();

        Connection conn=null;
        PreparedStatement stmt=null;
        ResultSet rs=null;

        try {
            String query="SELECT intervento.*, "
                    +"items.valore AS situazione_nome, "
                    +"items.colore AS situazione_colore, "
                    +"COALESCE(tecnici.tecnici_nome,'') AS tecnici_nome, "
                    +"COALESCE(tecnici.ditte_incaricate,'') AS ditte_incaricate, "
                    +"COALESCE(modulo_generico.id,'') AS id_modulo_generico, "
                    +"COALESCE(modulo_elettrico.id,'') AS id_modulo_elettrico, "
                    +"COALESCE(modulo_idraulico.id,'') AS id_modulo_idraulico "
                    +" FROM intervento "
                    +" LEFT OUTER JOIN items ON items.id=intervento.id_situazione "
                    +" LEFT OUTER JOIN intervento_modulo AS modulo_generico ON modulo_generico.id_intervento=intervento.id AND modulo_generico.tipologia='' AND modulo_generico.stato='1' "
                    +" LEFT OUTER JOIN intervento_modulo AS modulo_elettrico ON modulo_elettrico.id_intervento=intervento.id AND modulo_elettrico.tipologia='elettrico' AND modulo_elettrico.stato='1' "
                    +" LEFT OUTER JOIN intervento_modulo AS modulo_idraulico ON modulo_idraulico.id_intervento=intervento.id AND modulo_idraulico.tipologia='idraulico' AND modulo_idraulico.stato='1' "
                    +" LEFT OUTER JOIN ( "
                        +"SELECT it.id_intervento, "
                        +"GROUP_CONCAT(CONCAT_WS(' ',s.nome,s.cognome) ORDER BY s.nome,s.cognome SEPARATOR ', ') AS tecnici_nome, "
                        +"GROUP_CONCAT(DISTINCT NULLIF(TRIM(s.ragione_sociale),'') ORDER BY s.ragione_sociale SEPARATOR ', ') AS ditte_incaricate "
                        +"FROM intervento_tecnico AS it "
                        +"LEFT OUTER JOIN soggetto AS s ON s.id=it.id_tecnico "
                        +"GROUP BY it.id_intervento "
                    +") AS tecnici ON tecnici.id_intervento=intervento.id "
                    +"WHERE intervento.stato='1' ";

            if(query_input!=null && !query_input.trim().equals("")) {
                query+=" AND "+query_input;
            }

            if(ordinamento!=null && !ordinamento.trim().equals("")) {
                query+=" ORDER BY "+ordinamento;
            } else {
                query+=" ORDER BY intervento.id DESC";
            }

            if(offset>=0) {
                query+=" LIMIT "+offset+","+Utility.righe_pagina;
            }

            conn=DBConnection.getConnection();
            stmt=conn.prepareStatement(query);
            rs=stmt.executeQuery();

            while(rs.next()) {

                Intervento intervento=new Intervento();

                intervento.setId(rs.getString("id"));
                intervento.setId_modulo_elettrico(rs.getString("id_modulo_elettrico"));
                intervento.setId_modulo_idraulico(rs.getString("id_modulo_idraulico"));
                intervento.setId_modulo_generico(rs.getString("id_modulo_generico"));
                
                intervento.setTipologia(rs.getString("tipologia"));
                intervento.setSottotipologia(rs.getString("sottotipologia"));
                intervento.setId_soggetto(rs.getString("id_soggetto"));
                intervento.setId_contratto(rs.getString("id_contratto"));
                intervento.setId_preventivo(rs.getString("id_preventivo"));
                intervento.setId_autore(rs.getString("id_autore"));
                intervento.setId_situazione(rs.getString("id_situazione"));

                intervento.setTitolo(rs.getString("titolo"));
                intervento.setDescrizione(rs.getString("descrizione"));
                intervento.setIntestatario(rs.getString("intestatario"));
                intervento.setReferente(rs.getString("referente"));
                intervento.setIndirizzo(rs.getString("indirizzo"));
                intervento.setCap(rs.getString("cap"));
                intervento.setComune(rs.getString("comune"));
                intervento.setTelefono(rs.getString("telefono"));
                intervento.setCellulare(rs.getString("cellulare"));
                intervento.setProvincia(rs.getString("provincia"));
                intervento.setEmail(rs.getString("email"));

                intervento.setData_creazione(rs.getString("data_creazione"));
                intervento.setData_programmata(rs.getString("data_programmata"));
                intervento.setData_inizio(rs.getString("data_inizio"));
                intervento.setData_fine(rs.getString("data_fine"));

                intervento.setPriorita(rs.getString("priorita"));
                intervento.setLavorazione(rs.getString("lavorazione"));
                intervento.setNote_interne(rs.getString("note_interne"));
                intervento.setNote(rs.getString("note"));
                intervento.setEsito(rs.getString("esito"));
                intervento.setFirma_cliente(rs.getString("firma_cliente"));
                intervento.setFirma_cliente_data_ora(rs.getString("firma_cliente_data_ora"));

                intervento.setSituazione_nome(rs.getString("situazione_nome"));
                intervento.setSituazione_colore(rs.getString("situazione_colore"));
                intervento.setTecnici_nome(rs.getString("tecnici_nome"));
                intervento.setDitte_incaricate(rs.getString("ditte_incaricate"));
                toReturn.add(intervento);
            }

        } catch(SQLException | ConnectionPoolException ex) {
            GestioneErrori.errore("GestioneIntervento","ricerca_intervento",ex);
        } finally {
            DBUtility.closeQuietly(rs);
            DBUtility.closeQuietly(stmt);
            DBConnection.releaseConnection(conn);
        }

        return toReturn;
    }

    // =========================================================
    // RECUPERO TECNICI INTERVENTO
    // =========================================================

    public ArrayList<InterventoTecnico> get_tecnici_intervento(String id_intervento) {

        ArrayList<InterventoTecnico> toReturn=new ArrayList<InterventoTecnico>();

        Connection conn=null;
        PreparedStatement stmt=null;
        ResultSet rs=null;

        try {

            String query="SELECT intervento_tecnico.*, "
                    +"CONCAT_WS(' - ',NULLIF(TRIM(soggetto.ragione_sociale),''),CONCAT_WS(' ',soggetto.nome,soggetto.cognome)) AS tecnico_nome "
                    +"FROM intervento_tecnico "
                    +"LEFT OUTER JOIN soggetto ON soggetto.id=intervento_tecnico.id_tecnico "
                    +"WHERE  intervento_tecnico.id_intervento="+Utility.is_null(id_intervento)+" "
                    +"ORDER BY intervento_tecnico.data_assegnazione ASC";

            conn=DBConnection.getConnection();
            stmt=conn.prepareStatement(query);
            rs=stmt.executeQuery();

            while(rs.next()) {

                InterventoTecnico tecnico=new InterventoTecnico();

                tecnico.setId(rs.getString("id"));
                tecnico.setId_intervento(rs.getString("id_intervento"));
                tecnico.setId_tecnico(rs.getString("id_tecnico"));
                tecnico.setData_assegnazione(rs.getString("data_assegnazione"));
                tecnico.setTecnico_nome(rs.getString("tecnico_nome"));

                toReturn.add(tecnico);
            }

        } catch(SQLException | ConnectionPoolException ex) {
            GestioneErrori.errore("GestioneIntervento","get_tecnici_intervento",ex);
        } finally {
            DBUtility.closeQuietly(rs);
            DBUtility.closeQuietly(stmt);
            DBConnection.releaseConnection(conn);
        }

        return toReturn;
    }

    // =========================================================
    // NUOVO INTERVENTO
    // =========================================================

    public String nuovo_intervento(Intervento i) {

        String query="INSERT INTO intervento (tipologia,sottotipologia,id_soggetto,id_contratto,id_preventivo,id_autore,id_situazione,titolo,descrizione,intestatario,referente,indirizzo,cap,comune,telefono,provincia,email,cellulare,data_programmata,priorita,lavorazione,note_interne,note,esito,firma_cliente) VALUES ("
                +Utility.is_null(i.getTipologia())+","
                +Utility.is_null(i.getSottotipologia())+","
                +Utility.is_null(i.getId_soggetto())+","
                +Utility.is_null(i.getId_contratto())+","
                +Utility.is_null(i.getId_preventivo())+","
                +Utility.is_null(i.getId_autore())+","
                +Utility.is_null(i.getId_situazione())+","
                +Utility.is_null(i.getTitolo())+","
                +Utility.is_null(i.getDescrizione())+","
                +Utility.is_null(i.getIntestatario())+","
                +Utility.is_null(i.getReferente())+","
                +Utility.is_null(i.getIndirizzo())+","
                +Utility.is_null(i.getCap())+","
                +Utility.is_null(i.getComune())+","
                +Utility.is_null(i.getTelefono())+","
                +Utility.is_null(i.getProvincia())+","
                +Utility.is_null(i.getEmail())+","
                +Utility.is_null(i.getCellulare())+","
                +(!Utility.elimina_null(i.getData_programmata()).equals("") ? Utility.is_null(i.getData_programmata()) : "NULL")+","
                +Utility.is_null(i.getPriorita())+","
                +Utility.is_null(i.getLavorazione())+","
                +Utility.is_null(i.getNote_interne())+","
                +Utility.is_null(i.getNote())+","
                +Utility.is_null(i.getEsito())+","
                +Utility.is_null(i.getFirma_cliente())+")";

        return Utility.getIstanza().query_insert(query);
    }

    // =========================================================
    // MODIFICA INTERVENTO
    // =========================================================

    public String modifica_intervento(Intervento i) {

        String query="UPDATE intervento SET "
                +"tipologia="+Utility.is_null(i.getTipologia())+","
                +"sottotipologia="+Utility.is_null(i.getSottotipologia())+","
                +"id_soggetto="+Utility.is_null(i.getId_soggetto())+","
                +"id_contratto="+Utility.is_null(i.getId_contratto())+","
                +"id_preventivo="+Utility.is_null(i.getId_preventivo())+","
                +"id_autore="+Utility.is_null(i.getId_autore())+","
                +"id_situazione="+Utility.is_null(i.getId_situazione())+","
                +"titolo="+Utility.is_null(i.getTitolo())+","
                +"descrizione="+Utility.is_null(i.getDescrizione())+","
                +"intestatario="+Utility.is_null(i.getIntestatario())+","
                +"referente="+Utility.is_null(i.getReferente())+","
                +"indirizzo="+Utility.is_null(i.getIndirizzo())+","
                +"cap="+Utility.is_null(i.getCap())+","
                +"comune="+Utility.is_null(i.getComune())+","
                +"telefono="+Utility.is_null(i.getTelefono())+","
                +"provincia="+Utility.is_null(i.getProvincia())+","
                +"email="+Utility.is_null(i.getEmail())+","
                +"data_programmata="+(!Utility.elimina_null(i.getData_programmata()).equals("") ? Utility.is_null(i.getData_programmata()) : "NULL")+","
                +"data_inizio="+(!Utility.elimina_null(i.getData_inizio()).equals("") ? Utility.is_null(i.getData_inizio()) : "NULL")+","
                +"data_fine="+(!Utility.elimina_null(i.getData_fine()).equals("") ? Utility.is_null(i.getData_fine()) : "NULL")+","
                +"priorita="+Utility.is_null(i.getPriorita())+","
                +"lavorazione="+Utility.is_null(i.getLavorazione())+","
                +"note_interne="+Utility.is_null(i.getNote_interne())+","
                +"note="+Utility.is_null(i.getNote())+","
                +"esito="+Utility.is_null(i.getEsito())+","
                +"firma_cliente="+Utility.is_null(i.getFirma_cliente())+" "
                +"WHERE id="+Utility.is_null(i.getId());

        return Utility.getIstanza().query(query);
    }


    // =========================================================
    // ASSEGNA TECNICO
    // =========================================================

    public String assegna_tecnico(String id_intervento,String id_tecnico) {
        String query="INSERT IGNORE INTO intervento_tecnico (id_intervento,id_tecnico) VALUES ("
                +Utility.is_null(id_intervento)+","
                +Utility.is_null(id_tecnico)+")";

        return Utility.getIstanza().query(query);
    }

    // =========================================================
    // RIMUOVE TECNICO
    // =========================================================

    public String rimuovi_tecnico(String id_intervento,String id_tecnico) {
        String query="DELETE FROM intervento_tecnico  WHERE id_intervento="+Utility.is_null(id_intervento)+" AND id_tecnico="+Utility.is_null(id_tecnico);
        return Utility.getIstanza().query(query);
    }

    // =========================================================
    //
    // INTERVENTO MODULO
    //
    // =========================================================
    
    public ArrayList<InterventoModulo> ricerca_intervento_modulo(String query_input,String ordinamento,int offset) {

        ArrayList<InterventoModulo> toReturn=new ArrayList<InterventoModulo>();

        Connection conn=null;
        PreparedStatement stmt=null;
        ResultSet rs=null;

        try {

            String query="SELECT intervento_modulo.* FROM intervento_modulo WHERE stato='1' ";

            if(query_input!=null && !query_input.trim().equals("")) {
                query+=" AND "+query_input;
            }

            if(ordinamento!=null && !ordinamento.trim().equals("")) {
                query+=" ORDER BY "+ordinamento;
            } else {
                query+=" ORDER BY intervento_modulo.id DESC";
            }

            if(offset>=0) {
                query+=" LIMIT "+offset+","+Utility.righe_pagina;
            }

            conn=DBConnection.getConnection();
            stmt=conn.prepareStatement(query);
            rs=stmt.executeQuery();

            while(rs.next()) {

                InterventoModulo modulo=new InterventoModulo();

                // DATI COMUNI

                modulo.setId(rs.getString("id"));
                modulo.setId_intervento(rs.getString("id_intervento"));
                modulo.setTipologia(rs.getString("tipologia"));

                modulo.setDitta_incaricata(rs.getString("ditta_incaricata"));
                modulo.setNome_tecnico(rs.getString("nome_tecnico"));                
                modulo.setData_sopralluogo(rs.getString("data_sopralluogo"));

                modulo.setContatore_tipologia(rs.getString("contatore_tipologia"));
                modulo.setContatore_potenza(rs.getDouble("contatore_potenza"));

                modulo.setLavori_carico_cliente(rs.getString("lavori_carico_cliente"));
                modulo.setFirma_tecnico(rs.getString("firma_tecnico"));
                modulo.setFirma_cliente(rs.getString("firma_cliente"));

                // =========================================
                // MODULO IDRAULICO
                // =========================================

                // Tipologia intervento

                modulo.setTipologia_intervento(rs.getString("tipologia_intervento"));
                modulo.setTipologia_intervento_altro(rs.getString("tipologia_intervento_altro"));

                // Impianto di riscaldamento esistente

                modulo.setGeneratore_tipologia(rs.getString("generatore_tipologia"));
                modulo.setGeneratore_altro(rs.getString("generatore_altro"));
                modulo.setGeneratore_marca_modello(rs.getString("generatore_marca_modello"));
                modulo.setGeneratore_potenza(rs.getDouble("generatore_potenza"));

                modulo.setDistribuzione_tipologia(rs.getString("distribuzione_tipologia"));
                modulo.setDistribuzione_altro(rs.getString("distribuzione_altro"));

                modulo.setAccumulo_acs(rs.getString("accumulo_acs"));
                modulo.setAccumulo_capacita(rs.getDouble("accumulo_capacita"));

                modulo.setProduzione_acs(rs.getString("produzione_acs"));
                modulo.setProduzione_acs_altro(rs.getString("produzione_acs_altro"));

                // Posizionamento unita interna

                modulo.setInterna_posizione(rs.getString("interna_posizione"));
                modulo.setInterna_posizione_altro(rs.getString("interna_posizione_altro"));
                modulo.setInterna_installazione(rs.getString("interna_installazione"));

                modulo.setInterna_larghezza(rs.getDouble("interna_larghezza"));
                modulo.setInterna_altezza(rs.getDouble("interna_altezza"));
                modulo.setInterna_profondita(rs.getDouble("interna_profondita"));

                modulo.setInterna_modifica_attacchi(rs.getString("interna_modifica_attacchi"));
                modulo.setInterna_note(rs.getString("interna_note"));

                // Posizionamento unita esterna

                modulo.setEsterna_posizione(rs.getString("esterna_posizione"));
                modulo.setEsterna_posizione_altro(rs.getString("esterna_posizione_altro"));
                modulo.setEsterna_installazione(rs.getString("esterna_installazione"));

                modulo.setEsterna_spazio_disponibile(rs.getString("esterna_spazio_disponibile"));
                modulo.setEsterna_distanza(rs.getDouble("esterna_distanza"));
                modulo.setEsterna_passaggio_tubazioni(rs.getString("esterna_passaggio_tubazioni"));
                modulo.setEsterna_opere_murarie(rs.getString("esterna_opere_murarie"));

                // Scarico fumi e condensa

                modulo.setScarico_fumi_esistente(rs.getString("scarico_fumi_esistente"));
                modulo.setScarico_fumi_tipologia(rs.getString("scarico_fumi_tipologia"));
                modulo.setScarico_fumi_altro(rs.getString("scarico_fumi_altro"));
                modulo.setScarico_fumi_riutilizzabile(rs.getString("scarico_fumi_riutilizzabile"));

                modulo.setScarico_condensa_disponibile(rs.getString("scarico_condensa_disponibile"));
                modulo.setScarico_modifica(rs.getString("scarico_modifica"));
                modulo.setScarico_note(rs.getString("scarico_note"));

                // =========================================
                // MODULO ELETTRICO
                // =========================================

                // Componenti impianto

                modulo.setPannelli_quantita(rs.getInt("pannelli_quantita"));
                modulo.setPannelli_modello(rs.getString("pannelli_modello"));

                modulo.setInverter_quantita(rs.getInt("inverter_quantita"));
                modulo.setInverter_modello(rs.getString("inverter_modello"));

                modulo.setBatteria(rs.getString("batteria"));
                modulo.setBatteria_potenza(rs.getDouble("batteria_potenza"));

                modulo.setOttimizzatori(rs.getString("ottimizzatori"));

                modulo.setColonnina(rs.getString("colonnina"));
                modulo.setColonnina_modello(rs.getString("colonnina_modello"));

                // Tipo abitazione e copertura

                modulo.setAbitazione_tipologia(rs.getString("abitazione_tipologia"));
                modulo.setAbitazione_tipologia_altro(rs.getString("abitazione_tipologia_altro"));
                modulo.setAbitazione_piani(rs.getInt("abitazione_piani"));
                modulo.setAbitazione_altezza_grondaia(rs.getDouble("abitazione_altezza_grondaia"));

                modulo.setTetto_tipologia(rs.getString("tetto_tipologia"));
                modulo.setTetto_tipologia_altro(rs.getString("tetto_tipologia_altro"));

                modulo.setCopertura_tipologia(rs.getString("copertura_tipologia"));
                modulo.setCopertura_tipologia_altro(rs.getString("copertura_tipologia_altro"));

                modulo.setStruttura_tipologia(rs.getString("struttura_tipologia"));
                modulo.setStruttura_tipologia_altro(rs.getString("struttura_tipologia_altro"));

                modulo.setCopertura_guaina(rs.getString("copertura_guaina"));
                modulo.setCopertura_stato(rs.getString("copertura_stato"));
                modulo.setCopertura_note(rs.getString("copertura_note"));

                // Messa in sicurezza

                modulo.setSicurezza_tipologia(rs.getString("sicurezza_tipologia"));
                modulo.setSicurezza_cesta_giorni(rs.getInt("sicurezza_cesta_giorni"));
                modulo.setSicurezza_cesta_su(rs.getString("sicurezza_cesta_su"));
                modulo.setSicurezza_altro(rs.getString("sicurezza_altro"));

                // Impianto di terra e interruttore generale

                modulo.setImpianto_terra(rs.getString("impianto_terra"));
                modulo.setImpianto_terra_sezione(rs.getString("impianto_terra_sezione"));

                modulo.setInterruttore_generale_a_norma(rs.getString("interruttore_generale_a_norma"));
                modulo.setInterruttore_generale_modello(rs.getString("interruttore_generale_modello"));
                modulo.setInterruttore_generale_altro(rs.getString("interruttore_generale_altro"));

                // Schema semplificato impianto

                modulo.setSchema_enel_quadro_metri(rs.getDouble("schema_enel_quadro_metri"));
                modulo.setSchema_enel_quadro_sezione(rs.getString("schema_enel_quadro_sezione"));
                modulo.setSchema_quadro_inverter_metri(rs.getDouble("schema_quadro_inverter_metri"));
                modulo.setSchema_inverter_pannelli_metri(rs.getDouble("schema_inverter_pannelli_metri"));

                modulo.setPunto_a_ohm(rs.getDouble("punto_a_ohm"));
                modulo.setPunto_a_sezione_cavo(rs.getString("punto_a_sezione_cavo"));

                modulo.setPunto_b_ohm(rs.getDouble("punto_b_ohm"));
                modulo.setPunto_b_sezione_cavo(rs.getString("punto_b_sezione_cavo"));

                modulo.setContatore_m2(rs.getString("contatore_m2"));
                modulo.setContatore_m2_sezione_cavo(rs.getString("contatore_m2_sezione_cavo"));

                modulo.setImpianto_note(rs.getString("impianto_note"));

                // Componenti esistenti

                modulo.setComponenti_esistenti(rs.getString("componenti_esistenti"));

                modulo.setPannelli_esistenti_quantita(rs.getInt("pannelli_esistenti_quantita"));
                modulo.setPannelli_esistenti_marca_modello(rs.getString("pannelli_esistenti_marca_modello"));

                modulo.setInverter_esistente_quantita(rs.getInt("inverter_esistente_quantita"));
                modulo.setInverter_esistente_marca_modello(rs.getString("inverter_esistente_marca_modello"));

                modulo.setBatteria_esistente_quantita(rs.getInt("batteria_esistente_quantita"));
                modulo.setBatteria_esistente_marca_modello(rs.getString("batteria_esistente_marca_modello"));

                // Posizionamento nuovi componenti

                modulo.setPosizione_inverter(rs.getString("posizione_inverter"));
                modulo.setPosizione_batteria(rs.getString("posizione_batteria"));
                modulo.setPosizione_colonnina(rs.getString("posizione_colonnina"));

                // Calata stringhe

                modulo.setCalata_stringhe(rs.getString("calata_stringhe"));
                modulo.setCalata_stringhe_forare(rs.getString("calata_stringhe_forare"));
                modulo.setCalata_stringhe_note(rs.getString("calata_stringhe_note"));

                // Connessione internet

                modulo.setInternet_tipologia(rs.getString("internet_tipologia"));
                modulo.setInternet_wifi(rs.getString("internet_wifi"));
                modulo.setInternet_note(rs.getString("internet_note"));

                // Funzione backup

                modulo.setBackup_tipologia(rs.getString("backup_tipologia"));
                modulo.setBackup_note(rs.getString("backup_note"));

                // Informazioni finali

                modulo.setContatore_potenza_esistente(rs.getDouble("contatore_potenza_esistente"));
                modulo.setStima_giorni_lavoro(rs.getInt("stima_giorni_lavoro"));

                // CHECKLIST

                modulo.setChecklist(rs.getString("checklist"));
                modulo.setSolare_termico_presente(rs.getString("solare_termico_presente"));

                // INFORMAZIONI DI SISTEMA

                modulo.setData_creazione(rs.getString("data_creazione"));
                modulo.setData_modifica(rs.getString("data_modifica"));

                toReturn.add(modulo);
            }

        } catch(ConnectionPoolException ex) {
            GestioneErrori.errore("GestioneInterventoModulo","ricerca_intervento_modulo",ex);
        } catch(SQLException ex) {
            GestioneErrori.errore("GestioneInterventoModulo","ricerca_intervento_modulo",ex);
        } finally {
            DBUtility.closeQuietly(rs);
            DBUtility.closeQuietly(stmt);
            DBConnection.releaseConnection(conn);
        }

        return toReturn;
    }
    
    public InterventoModulo get_intervento_modulo(String id){
        ArrayList<InterventoModulo> elenco=ricerca_intervento_modulo("intervento_modulo.id="+Utility.is_null(id),"",-1);

        if(!elenco.isEmpty()){
            return elenco.get(0);
        }

        return new InterventoModulo();
    }
    
    public InterventoModulo get_intervento_modulo_by_intervento(int id_intervento,String tipologia){
        if(!InterventoModulo.TIPOLOGIA_ELETTRICO.equals(tipologia) && !InterventoModulo.TIPOLOGIA_IDRAULICO.equals(tipologia)){
            return new InterventoModulo();
        }

        ArrayList<InterventoModulo> elenco=ricerca_intervento_modulo("intervento_modulo.id_intervento="+id_intervento+" AND intervento_modulo.tipologia='"+tipologia+"'","",-1);

        if(!elenco.isEmpty()){
            return elenco.get(0);
        }

        return new InterventoModulo();
    }

    
    public void crea_intervento_modulo(String id_intervento,String tipologia){
        if(id_intervento.equals("")){
            return;
        }
        Connection conn=null;
        PreparedStatement stmt=null;
        try{

            String query="INSERT INTO intervento_modulo(id_intervento,tipologia,stato) VALUES(?,?,1) ON DUPLICATE KEY UPDATE stato=1";

            conn=DBConnection.getConnection();
            stmt=conn.prepareStatement(query);
            stmt.setString(1,id_intervento);
            stmt.setString(2,tipologia);
            stmt.executeUpdate();

        }catch(ConnectionPoolException ex){
            GestioneErrori.errore("GestioneInterventoModulo","crea_intervento_modulo",ex);
        }catch(SQLException ex){
            GestioneErrori.errore("GestioneInterventoModulo","crea_intervento_modulo",ex);
        }finally{
            DBUtility.closeQuietly(stmt);
            DBConnection.releaseConnection(conn);
        }
    }
    
}
