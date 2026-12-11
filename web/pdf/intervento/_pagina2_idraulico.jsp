<%@page import="java.net.URL"%>
<%@page import="java.util.ArrayList"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="beans.InterventoTecnico"%>
<%@page import="java.util.Base64"%>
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

    private PdfPCell cella_firma(String etichetta,String firma,Font font){
        PdfPCell c=cella();
        c.setMinimumHeight(85);
        c.setHorizontalAlignment(Element.ALIGN_CENTER);

        Paragraph p=paragrafo(etichetta,font);
        p.setAlignment(Element.ALIGN_CENTER);
        c.addElement(p);

        firma=testo(firma).trim();

        if(!firma.equals("")){

            try{

                Image img;

                if(firma.startsWith("file:") || firma.startsWith("http:") || firma.startsWith("https:") || firma.startsWith("jar:")){

                    // Firma da file immagine
                    img=Image.getInstance(new java.net.URL(firma));

                }else{

                    // Firma Base64
                    if(firma.startsWith("data:"))
                        firma=firma.substring(firma.indexOf(",")+1);

                    byte[] bytes=Base64.getMimeDecoder().decode(firma);
                    img=Image.getInstance(bytes);

                }

                img.scaleToFit(170,55);
                img.setAlignment(Element.ALIGN_CENTER);

                c.addElement(img);

            }catch(Exception ex){
                System.out.println("Errore caricamento firma PDF: "+ex.getMessage());
                c.addElement(paragrafo("Firma non disponibile",font));
            }

        }else{
            spazio(c,40);
            Paragraph linea=paragrafo("__________________________",font);
            linea.setAlignment(Element.ALIGN_CENTER);
            c.addElement(linea);

        }

        return c;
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
    // CONTENITORE SEZIONI 4 E 5
    // =====================================================

    PdfPTable tabella45=new PdfPTable(1);
    tabella45.setWidthPercentage(100);

    PdfPCell corpo=cella_bordo();
    corpo.setPadding(8);


    // =====================================================
    // 4. POSIZIONAMENTO UNITÀ ESTERNA
    // =====================================================

    corpo.addElement(titolo("4. POSIZIONAMENTO UNITÀ ESTERNA (POMPA DI CALORE)",font_sezione));

    PdfPTable esterna=new PdfPTable(new float[]{65,35});
    esterna.setWidthPercentage(100);


    // Posizione prevista

    c=cella();

    c.addElement(paragrafo("Posizione prevista:",font_bold));

    c.addElement(checkbox(writer,m.getEsterna_posizione(),"balcone","Balcone",font_normale));
    c.addElement(checkbox(writer,m.getEsterna_posizione(),"terrazzo","Terrazzo",font_normale));
    c.addElement(checkbox(writer,m.getEsterna_posizione(),"giardino","Giardino",font_normale));
    c.addElement(checkbox(writer,m.getEsterna_posizione(),"parete_esterna","Parete esterna",font_normale));
    c.addElement(checkbox(writer,m.getEsterna_posizione(),"copertura","Copertura",font_normale));
    c.addElement(checkbox_altro(writer,m.getEsterna_posizione(),"altro","Altro:",m.getEsterna_posizione_altro(),font_normale,font_valore));

    esterna.addCell(c);


    // Tipologia installazione

    c=cella();

    c.addElement(paragrafo("Tipologia installazione:",font_bold));

    c.addElement(checkbox(writer,m.getEsterna_installazione(),"pavimento","A pavimento",font_normale));
    c.addElement(checkbox(writer,m.getEsterna_installazione(),"parete_staffe","A parete con staffe",font_normale));

    esterna.addCell(c);


    // Spazio disponibile

    c=cella();
    c.setColspan(2);

    c.addElement(campo("Spazio disponibile per unità esterna:",m.getEsterna_spazio_disponibile(),font_normale,font_valore));

    spazio(c,5);

    c.addElement(campo("Distanza indicativa tra unità interna ed esterna (m):",numero(m.getEsterna_distanza()),font_normale,font_valore));

    esterna.addCell(c);


    // Passaggio tubazioni

    c=cella();
    c.setColspan(2);

    c.addElement(paragrafo("Possibilità di passaggio tubazioni:",font_bold));

    c.addElement(checkbox(writer,m.getEsterna_passaggio_tubazioni(),"si","Sì",font_normale));
    c.addElement(checkbox(writer,m.getEsterna_passaggio_tubazioni(),"no","No",font_normale));

    esterna.addCell(c);


    // Carotaggi e opere murarie

    c=cella();
    c.setColspan(2);

    c.addElement(paragrafo("Necessità di carotaggi o opere murarie:",font_bold));

    c.addElement(checkbox(writer,m.getEsterna_opere_murarie(),"si","Sì",font_normale));
    c.addElement(checkbox(writer,m.getEsterna_opere_murarie(),"no","No",font_normale));

    esterna.addCell(c);

    corpo.addElement(esterna);

    spazio(corpo,12);


    // =====================================================
    // 5. SCARICO FUMI E CONDENSA
    // =====================================================

    corpo.addElement(titolo("5. SCARICO FUMI E CONDENSA",font_sezione));

    PdfPTable scarico=new PdfPTable(new float[]{65,35});
    scarico.setWidthPercentage(100);


    // Presenza scarico fumi esistente

    c=cella();
    c.setColspan(2);

    c.addElement(paragrafo("Presenza scarico fumi esistente:",font_bold));
    c.addElement(si_no(writer,m.getScarico_fumi_esistente(),font_normale));

    scarico.addCell(c);


    // Tipologia scarico

    c=cella();

    c.addElement(paragrafo("Tipologia scarico:",font_bold));

    c.addElement(checkbox(writer,m.getScarico_fumi_tipologia(),"canna_fumaria","Canna fumaria",font_normale));
    c.addElement(checkbox(writer,m.getScarico_fumi_tipologia(),"parete","Scarico a parete",font_normale));
    c.addElement(checkbox_altro(writer,m.getScarico_fumi_tipologia(),"altro","Altro:",m.getScarico_fumi_altro(),font_normale,font_valore));

    scarico.addCell(c);


    // Scarico fumi riutilizzabile

    c=cella();

    c.addElement(paragrafo("Scarico fumi riutilizzabile:",font_bold));

    c.addElement(checkbox(writer,m.getScarico_fumi_riutilizzabile(),"si","Sì",font_normale));
    c.addElement(checkbox(writer,m.getScarico_fumi_riutilizzabile(),"no","No",font_normale));

    scarico.addCell(c);


    // Scarico condensa disponibile

    c=cella();
    c.setColspan(2);

    c.addElement(paragrafo("Scarico condensa disponibile:",font_bold));

    c.addElement(checkbox(writer,m.getScarico_condensa_disponibile(),"si","Sì",font_normale));
    c.addElement(checkbox(writer,m.getScarico_condensa_disponibile(),"no","No",font_normale));

    scarico.addCell(c);


    // Realizzazione o modifica scarichi

    c=cella();
    c.setColspan(2);

    c.addElement(paragrafo("Necessità di realizzazione o modifica scarichi:",font_bold));

    c.addElement(checkbox(writer,m.getScarico_modifica(),"si","Sì",font_normale));
    c.addElement(checkbox(writer,m.getScarico_modifica(),"no","No",font_normale));

    scarico.addCell(c);


    // Note

    c=cella();
    c.setColspan(2);
    c.setMinimumHeight(35);

    c.addElement(campo("Note:",m.getScarico_note(),font_normale,font_valore));

    scarico.addCell(c);

    corpo.addElement(scarico);

    spazio(corpo,10);


    // =====================================================
    // EVENTUALI LAVORI A CARICO DEL CLIENTE
    // =====================================================

    corpo.addElement(titolo("EVENTUALI LAVORI A CARICO DEL CLIENTE",font_sezione));

    PdfPTable lavori=new PdfPTable(1);
    lavori.setWidthPercentage(100);

    c=cella();
    c.setMinimumHeight(35);

    if(testo(m.getLavori_carico_cliente()).trim().equals("")){
        c.addElement(paragrafo("________________________________________________________________________________________",font_normale));
    }else{
        c.addElement(paragrafo(m.getLavori_carico_cliente(),font_valore));
    }

    lavori.addCell(c);

    corpo.addElement(lavori);

    tabella45.addCell(corpo);

    pdf.add(tabella45);


    // =====================================================
    // DATA E FIRME
    // =====================================================

    PdfPTable firme=new PdfPTable(new float[]{20,40,40});
    firme.setWidthPercentage(100);
    firme.setSpacingBefore(15);


    // Data

    c=cella();

    c.addElement(paragrafo("DATA",font_bold));
    spazio(c,8);

    String data_firma=data_it(i.getFirma_cliente_data_ora());

    c.addElement(paragrafo(data_firma.equals("")?"____________":data_firma,font_valore));

    firme.addCell(c);


    // Firma tecnico
    String firma_tecnico="";
    String id_tecnico_caposquadra=Utility.getIstanza().query_select("SELECT id_tecnico FROM intervento_tecnico WHERE id_intervento="+Utility.is_null(i.getId())+" ORDER BY id ASC LIMIT 1", "id_tecnico");
    if(id_tecnico_caposquadra!=null && !id_tecnico_caposquadra.equals(""))
        firma_tecnico=Utility.elimina_null(Utility.getIstanza().query_select("SELECT firma FROM soggetto WHERE id="+Utility.is_null(id_tecnico_caposquadra), "firma"));

    if(!firma_tecnico.equals("")){
        URL url_firma=application.getResource("/allegati/"+firma_tecnico);
        firma_tecnico=url_firma!=null?url_firma.toExternalForm():"";
    }

    firme.addCell(cella_firma("FIRMA TECNICO",firma_tecnico,font_bold));

    // Firma cliente
    firme.addCell(cella_firma("FIRMA CLIENTE",i.getFirma_cliente(),font_bold));

    // Firma cliente

    firme.addCell(cella_firma("FIRMA CLIENTE",i.getFirma_cliente(),font_bold));

    pdf.add(firme);


    // =====================================================
    // VERSIONE DOCUMENTO - PIEDE PAGINA
    // =====================================================

    ColumnText.showTextAligned(writer.getDirectContent(),Element.ALIGN_RIGHT,new Phrase("VERS. 2026-1",font_piccolo),pdf.right(),15,0);

%>