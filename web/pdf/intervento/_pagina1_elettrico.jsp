<%@page import="gestioneDB.GestioneSoggetto"%>
<%@page import="beans.InterventoTecnico"%>
<%@page import="beans.Soggetto"%>
<%@page import="java.util.ArrayList"%>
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

    private Paragraph riga(){
        Paragraph p=new Paragraph();
        p.setLeading(15);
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

    private void opzione(Paragraph p,PdfWriter writer,boolean selezionato,String etichetta,Font font){

        p.add(quadratino(writer,selezionato));
        p.add(new Chunk(" "+etichetta+"   ",font));
    }

    private void opzione(Paragraph p,PdfWriter writer,String campo,String valore,String etichetta,Font font){

        opzione(p,writer,InterventoModulo.is_selezionato(campo,valore),etichetta,font);
    }

    private void si_no(Paragraph p,PdfWriter writer,String valore,Font font){

        opzione(p,writer,"si".equalsIgnoreCase(valore),"SÌ",font);
        opzione(p,writer,"no".equalsIgnoreCase(valore),"NO",font);
    }

    private void valore(Paragraph p,String valore,Font font){

        valore=testo(valore);

        p.add(new Chunk(valore.equals("")?"____________":valore,font));
    }

    private void altro(Paragraph p,String campo,String specifica,Font font){

        if(InterventoModulo.is_selezionato(campo,"altro") && !testo(specifica).trim().equals(""))
            p.add(new Chunk("("+specifica+") ",font));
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

    Font font_header=new Font(Font.FontFamily.HELVETICA,10,Font.NORMAL,BaseColor.BLACK);
    Font font_etichetta=new Font(Font.FontFamily.HELVETICA,9,Font.ITALIC,BaseColor.BLACK);
    Font font_sezione=new Font(Font.FontFamily.HELVETICA,10,Font.BOLD,BaseColor.BLACK);

    PdfPCell c;
    Paragraph p;


    // =====================================================
    // INTESTAZIONE E LOGO
    // =====================================================

    PdfPTable header=new PdfPTable(new float[]{33,67});
    header.setWidthPercentage(100);
    header.setSpacingAfter(12);

    c=cella();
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

    p=paragrafo("MODULO SOPRALLUOGO PER IMPIANTO FOTOVOLTAICO",font_header);
    p.setAlignment(Element.ALIGN_RIGHT);

    c.addElement(p);
    header.addCell(c);

    pdf.add(header);


    // =====================================================
    // DATI GENERALI E COMPONENTI IMPIANTO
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
    c.setVerticalAlignment(Element.ALIGN_MIDDLE);

    p=riga();

    opzione(p,writer,m.getContatore_tipologia(),"monofase","MONOFASE",font_normale);
    opzione(p,writer,m.getContatore_tipologia(),"trifase","TRIFASE",font_normale);

    p.add(new Chunk("TOT KW ",font_normale));
    valore(p,numero(m.getContatore_potenza()),font_valore);

    c.addElement(p);

    dati.addCell(c);


    // Pannelli

    c=cella_bordo();
    c.setMinimumHeight(48);

    c.addElement(paragrafo("QUANTITÀ E MODELLO PANNELLI",font_etichetta));

    p=riga();

    p.add(new Chunk("Quantità: ",font_normale));
    valore(p,numero(m.getPannelli_quantita()),font_valore);

    c.addElement(p);

    c.addElement(paragrafo(testo(m.getPannelli_modello()),font_valore));

    dati.addCell(c);


    // Batteria

    c=cella_bordo();

    p=riga();

    p.add(new Chunk("BATTERIA     ",font_normale));
    si_no(p,writer,m.getBatteria(),font_normale);

    c.addElement(p);

    p=riga();

    p.add(new Chunk("POTENZA ACCUMULO: ",font_normale));
    valore(p,numero(m.getBatteria_potenza()),font_valore);

    c.addElement(p);

    dati.addCell(c);


    // Inverter e ottimizzatori

    c=cella_bordo();
    c.setMinimumHeight(60);

    c.addElement(paragrafo("QUANTITÀ E MODELLO INVERTER",font_etichetta));

    p=riga();

    p.add(new Chunk("Quantità: ",font_normale));
    valore(p,numero(m.getInverter_quantita()),font_valore);

    c.addElement(p);

    c.addElement(paragrafo(testo(m.getInverter_modello()),font_valore));

    spazio(c,4);

    p=riga();

    p.add(new Chunk("OTTIMIZZATORI     ",font_etichetta));
    si_no(p,writer,m.getOttimizzatori(),font_normale);

    c.addElement(p);

    dati.addCell(c);


    // Colonnina ricarica veicoli

    c=cella_bordo();

    c.addElement(paragrafo("COLONNINA RICARICA VEICOLI E MODELLO",font_etichetta));
    c.addElement(paragrafo(testo(m.getColonnina_modello()),font_valore));

    spazio(c,5);

    p=riga();

    si_no(p,writer,m.getColonnina(),font_normale);

    c.addElement(p);

    dati.addCell(c);

    pdf.add(dati);


    // =====================================================
    // TIPO ABITAZIONE CASA E COPERTURA
    // =====================================================

    PdfPTable abitazione=new PdfPTable(1);
    abitazione.setWidthPercentage(100);
    abitazione.setSpacingBefore(12);

    c=cella_bordo();
    c.setPadding(8);

    c.addElement(paragrafo("TIPO ABITAZIONE CASA E COPERTURA",font_sezione));

    spazio(c,5);


    // Tipo abitazione

    p=riga();

    opzione(p,writer,m.getAbitazione_tipologia(),"singola","SINGOLA",font_normale);
    opzione(p,writer,m.getAbitazione_tipologia(),"bifamiliare","BIFAMILIARE",font_normale);
    opzione(p,writer,m.getAbitazione_tipologia(),"a_schiera","A SCHIERA",font_normale);
    opzione(p,writer,m.getAbitazione_tipologia(),"condominio","CONDOMINIO",font_normale);
    opzione(p,writer,m.getAbitazione_tipologia(),"altro","ALTRO",font_normale);

    altro(p,m.getAbitazione_tipologia(),m.getAbitazione_tipologia_altro(),font_valore);

    c.addElement(p);

    spazio(c,9);


    // Numero piani e altezza grondaia

    p=riga();

    p.add(new Chunk("NUMERO PIANI   ",font_etichetta));

    opzione(p,writer,m.getAbitazione_piani()==1,"1",font_normale);
    opzione(p,writer,m.getAbitazione_piani()==2,"2",font_normale);
    opzione(p,writer,m.getAbitazione_piani()==3,"3",font_normale);
    opzione(p,writer,m.getAbitazione_piani()>3,"ALTRO",font_normale);

    if(m.getAbitazione_piani()>3)
        p.add(new Chunk(numero(m.getAbitazione_piani())+"    ",font_valore));

    p.add(new Chunk("ALTEZZA DA TERRA A GRONDAIA: MT ",font_normale));
    valore(p,numero(m.getAbitazione_altezza_grondaia()),font_valore);

    c.addElement(p);

    spazio(c,9);


    // Tipo tetto

    p=riga();

    p.add(new Chunk("TIPO TETTO   ",font_normale));

    opzione(p,writer,m.getTetto_tipologia(),"inclinato","INCLINATO",font_normale);
    opzione(p,writer,m.getTetto_tipologia(),"piano","PIANO",font_normale);
    opzione(p,writer,m.getTetto_tipologia(),"altro","ALTRO",font_normale);

    altro(p,m.getTetto_tipologia(),m.getTetto_tipologia_altro(),font_valore);

    c.addElement(p);

    spazio(c,9);


    // Tipo copertura

    p=riga();

    p.add(new Chunk("TIPO COPERTURA   ",font_normale));

    opzione(p,writer,m.getCopertura_tipologia(),"tegola","TEGOLA",font_normale);
    opzione(p,writer,m.getCopertura_tipologia(),"coppi","COPPI",font_normale);
    opzione(p,writer,m.getCopertura_tipologia(),"lamiera_esistente","LAMIERA ESISTENTE",font_normale);
    opzione(p,writer,m.getCopertura_tipologia(),"altro","ALTRO",font_normale);

    altro(p,m.getCopertura_tipologia(),m.getCopertura_tipologia_altro(),font_valore);

    c.addElement(p);

    spazio(c,9);


    // Tipo struttura

    p=riga();

    p.add(new Chunk("TIPO STRUTTURA   ",font_normale));

    opzione(p,writer,m.getStruttura_tipologia(),"legno","LEGNO",font_normale);
    opzione(p,writer,m.getStruttura_tipologia(),"legno_ventilato","LEGNO VENTILATO",font_normale);
    opzione(p,writer,m.getStruttura_tipologia(),"legno_tavelline","LEGNO CON TAVELLINE",font_normale);

    c.addElement(p);

    p=riga();

    opzione(p,writer,m.getStruttura_tipologia(),"cls","CLS",font_normale);
    opzione(p,writer,m.getStruttura_tipologia(),"tavelloni","TAVELLONI",font_normale);
    opzione(p,writer,m.getStruttura_tipologia(),"cls_tavelloni","CLS + TAVELLONI",font_normale);
    opzione(p,writer,m.getStruttura_tipologia(),"altro","ALTRO",font_normale);

    altro(p,m.getStruttura_tipologia(),m.getStruttura_tipologia_altro(),font_valore);

    c.addElement(p);

    spazio(c,5);


    // Guaina

    p=riga();

    p.add(new Chunk("GUAINA   ",font_normale));
    si_no(p,writer,m.getCopertura_guaina(),font_normale);

    c.addElement(p);

    spazio(c,5);


    // Stato copertura

    p=riga();

    p.add(new Chunk("STATO COPERTURA   ",font_normale));

    opzione(p,writer,m.getCopertura_stato(),"ottimo","OTTIMO",font_normale);
    opzione(p,writer,m.getCopertura_stato(),"sufficiente","SUFFICIENTE",font_normale);
    opzione(p,writer,m.getCopertura_stato(),"pessimo","PESSIMO",font_normale);

    c.addElement(p);

    spazio(c,7);


    // Note copertura

    c.addElement(paragrafo("NOTE",font_normale));

    if(!testo(m.getCopertura_note()).trim().equals(""))
        c.addElement(paragrafo(m.getCopertura_note(),font_valore));
    else
        spazio(c,12);

    abitazione.addCell(c);

    pdf.add(abitazione);


    // =====================================================
    // MESSA IN SICUREZZA
    // =====================================================

    PdfPTable sicurezza=new PdfPTable(1);
    sicurezza.setWidthPercentage(100);
    sicurezza.setSpacingBefore(12);

    c=cella_bordo();
    c.setPadding(8);


    // Utilizzo cesta

    p=riga();

    p.add(new Chunk("MESSA IN SICUREZZA       ",font_sezione));
    p.add(new Chunk("UTILIZZO CESTA   ",font_normale));

    opzione(p,writer,m.getSicurezza_tipologia(),"no_cesta","NO",font_normale);
    opzione(p,writer,m.getSicurezza_tipologia(),"cesta","SÌ",font_normale);

    p.add(new Chunk("PER N. ",font_normale));
    valore(p,numero(m.getSicurezza_cesta_giorni()),font_valore);
    p.add(new Chunk(" GIORNI",font_normale));

    c.addElement(p);

    spazio(c,5);


    // Posizionamento cesta

    p=riga();

    p.add(new Chunk("CESTA SU   ",font_normale));

    opzione(p,writer,m.getSicurezza_cesta_su(),"suolo_cliente","SUOLO CLIENTE",font_normale);
    opzione(p,writer,m.getSicurezza_cesta_su(),"suolo_pubblico","SUOLO PUBBLICO",font_normale);
    opzione(p,writer,m.getSicurezza_cesta_su(),"altra_proprieta","IN ALTRA PROPRIETÀ",font_normale);

    c.addElement(p);

    spazio(c,5);


    // Misure di sicurezza

    p=riga();

    opzione(p,writer,m.getSicurezza_tipologia(),"parapetti","PARAPETTI",font_normale);
    opzione(p,writer,m.getSicurezza_tipologia(),"trabattello","TRABATTELLO",font_normale);
    opzione(p,writer,m.getSicurezza_tipologia(),"ponteggio","PONTEGGIO",font_normale);
    opzione(p,writer,m.getSicurezza_tipologia(),"linea_vita_esistente","LINEA VITA ESISTENTE",font_normale);
    opzione(p,writer,m.getSicurezza_tipologia(),"scala","SCALA",font_normale);

    c.addElement(p);

    spazio(c,7);


    // Altro

    c.addElement(paragrafo("ALTRO",font_normale));

    if(!testo(m.getSicurezza_altro()).trim().equals(""))
        c.addElement(paragrafo(m.getSicurezza_altro(),font_valore));
    else
        spazio(c,10);

    sicurezza.addCell(c);

    pdf.add(sicurezza);


    // =====================================================
    // IMPIANTO DI TERRA E INTERRUTTORE GENERALE
    // =====================================================

    PdfPTable impianto=new PdfPTable(1);
    impianto.setWidthPercentage(100);
    impianto.setSpacingBefore(12);

    c=cella_bordo();
    c.setPadding(8);


    // Impianto di terra

    p=riga();

    p.add(new Chunk("IMPIANTO DI TERRA   ",font_normale));

    opzione(p,writer,m.getImpianto_terra(),"esistente","ESISTENTE CON SEZIONE",font_normale);

    valore(p,m.getImpianto_terra_sezione(),font_valore);

    p.add(new Chunk("    ",font_normale));

    opzione(p,writer,m.getImpianto_terra(),"da_realizzare","NON PRESENTE - DA REALIZZARE",font_normale);

    c.addElement(p);

    spazio(c,9);


    // Interruttore generale

    p=riga();

    p.add(new Chunk("INTERRUTTORE GENERALE (FARE FOTO)   ",font_normale));

    opzione(p,writer,m.getInterruttore_generale_a_norma(),"si","A NORMA",font_normale);
    opzione(p,writer,m.getInterruttore_generale_a_norma(),"no","NON A NORMA",font_normale);

    c.addElement(p);

    p=riga();

    p.add(new Chunk("MODELLO: ",font_normale));
    valore(p,m.getInterruttore_generale_modello(),font_valore);

    c.addElement(p);

    spazio(c,7);


    // Altro interruttore generale

    p=riga();

    opzione(p,writer,!testo(m.getInterruttore_generale_altro()).trim().equals(""),"ALTRO",font_normale);

    p.add(new Chunk(testo(m.getInterruttore_generale_altro()),font_valore));

    c.addElement(p);

    impianto.addCell(c);

    pdf.add(impianto);


    // =====================================================
    // VERSIONE DOCUMENTO - PIEDE PAGINA
    // =====================================================

    ColumnText.showTextAligned(writer.getDirectContent(),Element.ALIGN_RIGHT,new Phrase("VERS. 2026-1",font_piccolo),pdf.right(),15,0);

%>