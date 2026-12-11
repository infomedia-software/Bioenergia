
package beans;

import java.sql.ResultSet;
import java.sql.SQLException;
import utility.Utility;

public class InterventoTecnico {

    private String id="";
    private String id_intervento="";
    private String id_tecnico="";
    private String data_assegnazione="";

    // Campo aggiuntivo recuperato tramite JOIN
    private String tecnico_nome="";

    public InterventoTecnico() {
    }

    public InterventoTecnico(ResultSet rs) throws SQLException {
        this.id=getString(rs,"id");
        this.id_intervento=getString(rs,"id_intervento");
        this.id_tecnico=getString(rs,"id_tecnico");
        this.data_assegnazione=getString(rs,"data_assegnazione");

        // Campo opzionale JOIN
        this.tecnico_nome=getOptionalString(rs,"tecnico_nome");
    }

    // =========================================================
    // METODI DI SUPPORTO
    // =========================================================

    private String getString(ResultSet rs,String campo) throws SQLException {
        String valore=rs.getString(campo);
        return valore==null?"":valore;
    }

    private String getOptionalString(ResultSet rs,String campo) {
        try {
            return getString(rs,campo);
        } catch(SQLException ex) {
            return "";
        }
    }

    // =========================================================
    // GETTER E SETTER
    // =========================================================

    public String getId() { return id; }
    public void setId(String id) { this.id=id; }

    public String getId_intervento() { return id_intervento; }
    public void setId_intervento(String id_intervento) { this.id_intervento=id_intervento; }

    public String getId_tecnico() { return id_tecnico; }
    public void setId_tecnico(String id_tecnico) { this.id_tecnico=id_tecnico; }

    public String getData_assegnazione() { return data_assegnazione; }
    public void setData_assegnazione(String data_assegnazione) { this.data_assegnazione=data_assegnazione; }
    public String getData_assegnazioneit() { return Utility.converti_data_formato_it(data_assegnazione); }

    // =========================================================
    // CAMPI JOIN
    // =========================================================

    public String getTecnico_nome() { return tecnico_nome; }
    public void setTecnico_nome(String tecnico_nome) { this.tecnico_nome=tecnico_nome; }
}
