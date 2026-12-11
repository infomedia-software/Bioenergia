<%@page import="beans.InterventoTecnico"%>
<%@page import="java.util.ArrayList"%>
<%@page import="gestioneDB.GestioneSoggetto"%>
<%@page import="beans.Soggetto"%>
<%@page import="java.text.DecimalFormat"%>
<%@page import="java.text.DecimalFormatSymbols"%>
<%@page import="java.util.Locale"%>
<%@page import="com.itextpdf.text.*"%>
<%@page import="com.itextpdf.text.pdf.*"%>
<%@page import="beans.Intervento"%>
<%@page import="beans.InterventoModulo"%>
<%@page import="utility.Utility"%>
<%@page pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>

<%!

    private String testo(String valore){
        return Utility.elimina_null(valore);
    }

    private String numero(double valore){
        if(valore==0)
            return "";

        return new DecimalFormat("0.##",new DecimalFormatSymbols(Locale.ITALY)).format(valore);
    }

    private String data_it(String data){
        data=testo(data);

        if(data.length()>=10 && data.substring(0,10).matches("\\d{4}-\\d{2}-\\d{2}"))
            return data.substring(8,10)+"/"+data.substring(5,7)+"/"+data.substring(0,4);

        return data;
    }

    private PdfPCell cella(){
        PdfPCell c=new PdfPCell();
        c.setBorder(Rectangle.NO_BORDER);
        c.setPadding(5);
        c.setVerticalAlignment(Element.ALIGN_TOP);
        return c;
    }

    private PdfPCell cella_bordo(){
        PdfPCell c=cella();
        c.setBorder(Rectangle.BOX);
        c.setBorderWidth(0.5f);
        return c;
    }

    private Paragraph paragrafo(String testo,Font font){
        Paragraph p=new Paragraph(testo,font);
        p.setLeading(13);
        return p;
    }

    private Paragraph campo(String etichetta,String valore,Font font_normale,Font font_valore){

        Paragraph p=new Paragraph();
        p.setLeading(14);
        p.add(new Chunk(etichetta+" ",font_normale));

        valore=testo(valore);

        p.add(new Chunk(valore.equals("")?"________________________":valore,font_valore));

        return p;
    }

    private Paragraph titolo(String testo,Font font){
        Paragraph p=new Paragraph(testo,font);
        p.setLeading(15);
        p.setSpacingBefore(5);
        p.setSpacingAfter(8);
        return p;
    }

    private void spazio(PdfPCell c,float altezza){
        Paragraph p=new Paragraph(" ");
        p.setLeading(altezza);
        c.addElement(p);
    }

    private Chunk quadratino(PdfWriter writer,boolean selezionato){

        PdfTemplate t=writer.getDirectContent().createTemplate(9,9);

        t.setColorStroke(BaseColor.BLACK);
        t.setLineWidth(0.6f);
        t.rectangle(0.7f,0.7f,7.6f,7.6f);
        t.stroke();

        if(selezionato){
            t.setLineWidth(1.3f);
            t.moveTo(2,4.5f);
            t.lineTo(3.8f,2.5f);
            t.lineTo(7,7);
            t.stroke();
        }
        try{
            Image img=Image.getInstance(t);
            return new Chunk(img,0,-1);
        }catch(BadElementException ex){
            throw new IllegalStateException("Errore generazione checkbox PDF",ex);
        }
    }

    private Paragraph checkbox(PdfWriter writer,String campo,String valore,String etichetta,Font font){

        Paragraph p=new Paragraph();
        p.setLeading(14);

        p.add(quadratino(writer,InterventoModulo.is_selezionato(campo,valore)));
        p.add(new Chunk(" "+etichetta,font));

        return p;
    }

    private Paragraph checkbox_altro(PdfWriter writer,String campo,String valore,String etichetta,String specifica,Font font,Font font_valore){

        Paragraph p=checkbox(writer,campo,valore,etichetta,font);

        if(InterventoModulo.is_selezionato(campo,valore)){
            p.add(new Chunk(" "+testo(specifica),font_valore));
        }else{
            p.add(new Chunk(" __________________",font));
        }

        return p;
    }

    private Paragraph si_no(PdfWriter writer,String valore,Font font){

        Paragraph p=new Paragraph();
        p.setLeading(14);

        p.add(quadratino(writer,"si".equalsIgnoreCase(valore)));
        p.add(new Chunk(" Sì     ",font));

        p.add(quadratino(writer,"no".equalsIgnoreCase(valore)));
        p.add(new Chunk(" No",font));

        return p;
    }

%>

<%
    Document pdf=(Document)request.getAttribute("pdf");
    PdfWriter writer=(PdfWriter)request.getAttribute("writer");

    Intervento i=(Intervento)request.getAttribute("intervento");
    InterventoModulo m=(InterventoModulo)request.getAttribute("modulo");

    Font font_normale=(Font)request.getAttribute("font_normale");
    Font font_piccolo=(Font)request.getAttribute("font_piccolo");
    Font font_bold=(Font)request.getAttribute("font_bold");
    Font font_valore=(Font)request.getAttribute("font_valore");

    Font font_sezione=new Font(Font.FontFamily.HELVETICA,10,Font.BOLD,BaseColor.BLACK);
    Font font_header=new Font(Font.FontFamily.HELVETICA,10,Font.NORMAL,BaseColor.BLACK);
    Font font_etichetta=new Font(Font.FontFamily.HELVETICA,9,Font.ITALIC,BaseColor.BLACK);


    // =====================================================
    // INTESTAZIONE E LOGO
    // =====================================================

    PdfPTable header=new PdfPTable(new float[]{33,67});
    header.setWidthPercentage(100);
    header.setSpacingAfter(12);

    PdfPCell c=cella();
    c.setPadding(0);
    c.setVerticalAlignment(Element.ALIGN_MIDDLE);

    try{
        Image logo=Image.getInstance(application.getResource("/img/bioenergia.png"));
        logo.scaleToFit(155,38);
        c.addElement(logo);
    }catch(Exception ex){
        c.addElement(paragrafo("BIOENERGIA",font_bold));
    }

    header.addCell(c);

    c=cella();
    c.setVerticalAlignment(Element.ALIGN_MIDDLE);

    Paragraph intestazione=paragrafo("MODULO SOPRALLUOGO PER CALDAIE IBRIDE / POMPE DI CALORE",font_header);
    intestazione.setAlignment(Element.ALIGN_RIGHT);

    c.addElement(intestazione);
    header.addCell(c);

    pdf.add(header);


    // =====================================================
    // DATI GENERALI
    // =====================================================

    PdfPTable dati=new PdfPTable(new float[]{50,50});
    dati.setWidthPercentage(100);

    // Ditta incaricata e tecnico

    c=cella_bordo();
    c.setMinimumHeight(42);

    String nome_tecnico="";
    ArrayList<InterventoTecnico> tecnici=i.getTecnici();
    for(InterventoTecnico it:tecnici){
        Soggetto tecnico=GestioneSoggetto.getIstanza().get_soggetto(it.getId_tecnico());
        nome_tecnico=tecnico.toString()+"\n"+nome_tecnico;
    }
    
    c.addElement(paragrafo("DITTA INCARICATA E NOME TECNICO",font_etichetta));
    //c.addElement(paragrafo(testo(nome_ditta),font_valore));
    c.addElement(paragrafo(testo(nome_tecnico),font_valore));
    
    dati.addCell(c);

    // Data e località

    c=cella_bordo();
    c.setMinimumHeight(42);

    c.addElement(paragrafo("DATA E LOCALITÀ",font_etichetta));
    c.addElement(paragrafo(data_it(m.getData_sopralluogo()),font_valore));
    c.addElement(paragrafo(testo(i.getComune())+" "+testo(i.getProvincia()),font_valore));

    dati.addCell(c);

    // Cliente

    c=cella_bordo();
    c.setMinimumHeight(42);

    c.addElement(paragrafo("CLIENTE",font_etichetta));
    c.addElement(paragrafo(testo(i.getIntestatario()),font_valore));
    c.addElement(paragrafo(testo(i.getIndirizzo()),font_normale));

    dati.addCell(c);

    // Contatore

    c=cella_bordo();

    c.addElement(paragrafo("POTENZA DEL CONTATORE:",font_normale));

    Paragraph contatore=new Paragraph();
    contatore.setLeading(17);

    contatore.add(quadratino(writer,"monofase".equalsIgnoreCase(m.getContatore_tipologia())));
    contatore.add(new Chunk(" MONOFASE    ",font_normale));

    contatore.add(quadratino(writer,"trifase".equalsIgnoreCase(m.getContatore_tipologia())));
    contatore.add(new Chunk(" TRIFASE    ",font_normale));

    contatore.add(new Chunk("TOT KW ",font_normale));
    contatore.add(new Chunk(numero(m.getContatore_potenza()),font_valore));

    c.addElement(contatore);

    dati.addCell(c);

    pdf.add(dati);


    // =====================================================
    // CONTENITORE SEZIONI 1 E 2
    // =====================================================

    PdfPTable tabella12=new PdfPTable(1);
    tabella12.setWidthPercentage(100);

    PdfPCell corpo=cella_bordo();
    corpo.setPadding(8);


    // =====================================================
    // 1. TIPOLOGIA DI INTERVENTO
    // =====================================================

    corpo.addElement(titolo("1. TIPOLOGIA DI INTERVENTO",font_sezione));

    corpo.addElement(checkbox(writer,m.getTipologia_intervento(),"caldaia_ibrida","Installazione caldaia ibrida (caldaia a condensazione + pompa di calore)",font_normale));

    spazio(corpo,5);

    corpo.addElement(checkbox(writer,m.getTipologia_intervento(),"caldaia_elettrica_pura","Installazione caldaia elettrica pura",font_normale));

    spazio(corpo,5);

    corpo.addElement(checkbox_altro(writer,m.getTipologia_intervento(),"altro","Altro:",m.getTipologia_intervento_altro(),font_normale,font_valore));

    spazio(corpo,14);


    // =====================================================
    // 2. IMPIANTO DI RISCALDAMENTO ESISTENTE
    // =====================================================

    corpo.addElement(titolo("2. IMPIANTO DI RISCALDAMENTO ESISTENTE",font_sezione));

    PdfPTable riscaldamento=new PdfPTable(new float[]{58,42});
    riscaldamento.setWidthPercentage(100);

    // Tipologia generatore attuale

    c=cella();

    c.addElement(paragrafo("Tipologia generatore attuale:",font_bold));

    c.addElement(checkbox(writer,m.getGeneratore_tipologia(),"caldaia_gas","Caldaia a gas",font_normale));
    c.addElement(checkbox(writer,m.getGeneratore_tipologia(),"caldaia_gpl","Caldaia GPL",font_normale));
    c.addElement(checkbox(writer,m.getGeneratore_tipologia(),"caldaia_gasolio","Caldaia gasolio",font_normale));
    c.addElement(checkbox(writer,m.getGeneratore_tipologia(),"pompa_di_calore","Pompa di calore",font_normale));
    c.addElement(checkbox_altro(writer,m.getGeneratore_tipologia(),"altro","Altro:",m.getGeneratore_altro(),font_normale,font_valore));

    riscaldamento.addCell(c);

    // Tipologia distribuzione

    c=cella();

    c.addElement(paragrafo("Tipologia distribuzione:",font_bold));

    c.addElement(checkbox(writer,m.getDistribuzione_tipologia(),"radiatori","Radiatori",font_normale));
    c.addElement(checkbox(writer,m.getDistribuzione_tipologia(),"pannelli_radianti","Pannelli radianti a pavimento",font_normale));
    c.addElement(checkbox(writer,m.getDistribuzione_tipologia(),"ventilconvettori","Ventilconvettori",font_normale));
    c.addElement(checkbox_altro(writer,m.getDistribuzione_tipologia(),"altro","Altro:",m.getDistribuzione_altro(),font_normale,font_valore));

    riscaldamento.addCell(c);

    // Marca e modello

    c=cella();
    c.setColspan(2);

    c.addElement(campo("Marca e modello generatore esistente:",m.getGeneratore_marca_modello(),font_normale,font_valore));

    spazio(c,5);

    c.addElement(campo("Potenza nominale (kW):",numero(m.getGeneratore_potenza()),font_normale,font_valore));

    riscaldamento.addCell(c);

    // Accumulo ACS

    c=cella();

    c.addElement(paragrafo("Presenza di accumulo ACS (acqua calda sanitaria):",font_bold));
    c.addElement(si_no(writer,m.getAccumulo_acs(),font_normale));

    spazio(c,7);

    c.addElement(campo("Capacità accumulo (litri):",numero(m.getAccumulo_capacita()),font_normale,font_valore));

    riscaldamento.addCell(c);

    // Produzione ACS

    c=cella();

    c.addElement(paragrafo("Produzione ACS:",font_bold));

    c.addElement(checkbox(writer,m.getProduzione_acs(),"istantanea","Istantanea",font_normale));
    c.addElement(checkbox(writer,m.getProduzione_acs(),"bollitore","Con bollitore",font_normale));
    c.addElement(checkbox_altro(writer,m.getProduzione_acs(),"altro","Altro:",m.getProduzione_acs_altro(),font_normale,font_valore));

    riscaldamento.addCell(c);

    corpo.addElement(riscaldamento);

    spazio(corpo,5);

    tabella12.addCell(corpo);

    pdf.add(tabella12);


    // =====================================================
    // 3. POSIZIONAMENTO UNITÀ INTERNA
    // =====================================================

    PdfPTable tabella3=new PdfPTable(1);
    tabella3.setWidthPercentage(100);
    tabella3.setSpacingBefore(12);

    corpo=cella_bordo();
    corpo.setPadding(8);

    corpo.addElement(titolo("3. POSIZIONAMENTO UNITÀ INTERNA",font_sezione));

    PdfPTable interna=new PdfPTable(new float[]{76,24});
    interna.setWidthPercentage(100);

    // Posizione unità interna

    c=cella();

    c.addElement(checkbox(writer,m.getInterna_posizione(),"stesso_punto","Nello stesso punto dell'attuale generatore (in sostituzione di quello esistente)",font_normale));

    c.addElement(checkbox_altro(writer,m.getInterna_posizione(),"altro","Altro locale:",m.getInterna_posizione_altro(),font_normale,font_valore));

    interna.addCell(c);

    // Installazione

    c=cella();

    c.addElement(paragrafo("Installazione:",font_bold));
    c.addElement(checkbox(writer,m.getInterna_installazione(),"parete","A parete",font_normale));
    c.addElement(checkbox(writer,m.getInterna_installazione(),"pavimento","A pavimento",font_normale));

    interna.addCell(c);

    // Dimensioni

    c=cella();
    c.setColspan(2);

    c.addElement(paragrafo("Spazio disponibile e dimensioni:",font_bold));

    c.addElement(campo("Larghezza (cm):",numero(m.getInterna_larghezza()),font_normale,font_valore));
    c.addElement(campo("Altezza (cm):",numero(m.getInterna_altezza()),font_normale,font_valore));
    c.addElement(campo("Profondità (cm):",numero(m.getInterna_profondita()),font_normale,font_valore));

    interna.addCell(c);

    // Modifica attacchi idraulici

    c=cella();
    c.setColspan(2);

    c.addElement(paragrafo("Necessità di modifiche agli attacchi idraulici esistenti:",font_bold));

    c.addElement(checkbox(writer,m.getInterna_modifica_attacchi(),"no","No",font_normale));
    c.addElement(checkbox(writer,m.getInterna_modifica_attacchi(),"si","Sì",font_normale));
    c.addElement(checkbox(writer,m.getInterna_modifica_attacchi(),"da_verificare","Da verificare",font_normale));

    interna.addCell(c);

    // Note e criticità

    c=cella();
    c.setColspan(2);

    c.addElement(campo("Note e criticità riscontrate:",m.getInterna_note(),font_normale,font_valore));

    interna.addCell(c);

    corpo.addElement(interna);

    tabella3.addCell(corpo);

    pdf.add(tabella3);


    // =====================================================
    // VERSIONE DOCUMENTO - PIEDE PAGINA
    // =====================================================

    ColumnText.showTextAligned(writer.getDirectContent(),Element.ALIGN_RIGHT,new Phrase("VERS. 2026-1",font_piccolo),pdf.right(),15,0);

%>