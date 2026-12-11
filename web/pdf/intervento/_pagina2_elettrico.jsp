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

        return new DecimalFormat("0.####",new DecimalFormatSymbols(Locale.ITALY)).format(valore);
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

    private Paragraph campo(String etichetta,String valore,Font font_normale,Font font_valore){

        Paragraph p=riga();

        p.add(new Chunk(etichetta+" ",font_normale));

        valore=testo(valore);

        p.add(new Chunk(valore.trim().equals("")?"________________________________________":valore,font_valore));

        return p;
    }

    private void riquadro(PdfContentByte cb,float x,float y,float larghezza,float altezza,String testo1,String testo2,Font font){

        cb.setColorStroke(BaseColor.BLACK);
        cb.setLineWidth(0.6f);
        cb.rectangle(x,y,larghezza,altezza);
        cb.stroke();

        if(testo2.equals("")){
            ColumnText.showTextAligned(cb,Element.ALIGN_CENTER,new Phrase(testo1,font),x+larghezza/2,y+altezza/2-3,0);
        }else{
            ColumnText.showTextAligned(cb,Element.ALIGN_CENTER,new Phrase(testo1,font),x+larghezza/2,y+altezza/2+3,0);
            ColumnText.showTextAligned(cb,Element.ALIGN_CENTER,new Phrase(testo2,font),x+larghezza/2,y+altezza/2-9,0);
        }
    }

    private void freccia(PdfContentByte cb,float x1,float x2,float y){

        cb.setColorStroke(BaseColor.BLACK);
        cb.setColorFill(BaseColor.BLACK);
        cb.setLineWidth(0.6f);

        cb.moveTo(x1,y);
        cb.lineTo(x2-5,y);
        cb.stroke();

        cb.moveTo(x2,y);
        cb.lineTo(x2-6,y+3);
        cb.lineTo(x2-6,y-3);
        cb.closePathFillStroke();
    }

    private Image schema_impianto(PdfWriter writer,InterventoModulo m,Font font_normale,Font font_valore) throws BadElementException{

        PdfTemplate t=writer.getDirectContent().createTemplate(535,65);

        float y=5;
        float h=34;

        // Riquadri dello schema
        riquadro(t,0,y,48,h,"ENEL","",font_normale);
        riquadro(t,151,y,64,h,"Q. GEN.","ABITAZ.",font_normale);
        riquadro(t,298,y,86,h,"INVERTER","GEN. FTV",font_normale);
        riquadro(t,451,y,84,h,"PANNELLI","FOTOVOLTAICI",font_normale);

        // Collegamenti
        freccia(t,48,151,22);
        freccia(t,215,298,22);
        freccia(t,384,451,22);

        Font font_schema=new Font(Font.FontFamily.HELVETICA,7,Font.NORMAL,BaseColor.BLACK);
        Font font_schema_valore=new Font(Font.FontFamily.HELVETICA,7,Font.BOLD,BaseColor.BLACK);

        // ENEL -> Quadro generale
        ColumnText.showTextAligned(t,Element.ALIGN_CENTER,new Phrase("MT: "+numero(m.getSchema_enel_quadro_metri()),font_schema_valore),99,43,0);
        ColumnText.showTextAligned(t,Element.ALIGN_CENTER,new Phrase("SEZ: "+testo(m.getSchema_enel_quadro_sezione()),font_schema),99,54,0);

        // Quadro generale -> Inverter
        ColumnText.showTextAligned(t,Element.ALIGN_CENTER,new Phrase("MT: "+numero(m.getSchema_quadro_inverter_metri()),font_schema_valore),256,43,0);

        // Inverter -> Pannelli
        ColumnText.showTextAligned(t,Element.ALIGN_CENTER,new Phrase("MT: "+numero(m.getSchema_inverter_pannelli_metri()),font_schema_valore),417,43,0);

        return Image.getInstance(t);
    }

    private void componente_esistente(PdfPCell c,PdfWriter writer,String etichetta,boolean presente,boolean compilato,int quantita,String modello,String descrizione_foto,Font font_normale,Font font_valore){

        Paragraph p=riga();

        p.add(new Chunk(etichetta+"    ",font_normale));

        opzione(p,writer,compilato && !presente,"NO",font_normale);
        opzione(p,writer,presente,"SÌ",font_normale);

        p.add(new Chunk("NUMERO ",font_normale));
        valore(p,numero(quantita),font_valore);

        c.addElement(p);

        p=riga();

        p.add(new Chunk("MARCA E MODELLO "+descrizione_foto+": ",font_normale));
        valore(p,modello,font_valore);

        c.addElement(p);
    }

    private PdfPCell cella_firma(String etichetta,String firma,Font font){

        PdfPCell c=cella();
        c.setMinimumHeight(75);
        c.setHorizontalAlignment(Element.ALIGN_CENTER);

        Paragraph p=paragrafo(etichetta,font);
        p.setAlignment(Element.ALIGN_CENTER);
        c.addElement(p);

        firma=testo(firma).trim();

        if(!firma.equals("")){

            try{

                if(firma.startsWith("data:"))
                    firma=firma.substring(firma.indexOf(",")+1);

                byte[] bytes=Base64.getMimeDecoder().decode(firma);

                Image img=Image.getInstance(bytes);
                img.scaleToFit(170,50);
                img.setAlignment(Element.ALIGN_CENTER);

                c.addElement(img);

            }catch(Exception ex){
                System.out.println("Errore caricamento firma PDF: "+ex.getMessage());
                c.addElement(paragrafo("Firma non disponibile",font));
            }

        }else{

            spazio(c,30);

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
    header.setSpacingAfter(5);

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
    // SCHEMA SEMPLIFICATO IMPIANTO
    // =====================================================

    pdf.add(paragrafo("SCHEMA SEMPLIFICATO IMPIANTO",font_etichetta));

    Image schema=schema_impianto(writer,m,font_normale,font_valore);
    schema.scaleToFit(pdf.right()-pdf.left(),65);
    schema.setAlignment(Element.ALIGN_CENTER);

    pdf.add(schema);

    pdf.add(paragrafo("ESEGUIRE MISURE DI IMPEDENZA CON FOTO - INDICARE SEMPRE LA SEZIONE DEL DIAMETRO CAVO",font_piccolo));


    // =====================================================
    // MISURE DI IMPEDENZA
    // =====================================================

    PdfPTable misure=new PdfPTable(new float[]{33,34,33});
    misure.setWidthPercentage(100);
    misure.setSpacingBefore(5);


    // Punto A

    c=cella_bordo();

    c.addElement(paragrafo("PUNTO A (ENEL)",font_bold));

    p=riga();
    p.add(new Chunk("OHM = ",font_normale));
    valore(p,numero(m.getPunto_a_ohm()),font_valore);
    c.addElement(p);

    p=riga();
    p.add(new Chunk("SEZ. CAVO = ",font_normale));
    valore(p,m.getPunto_a_sezione_cavo(),font_valore);
    c.addElement(p);

    misure.addCell(c);


    // Punto B

    c=cella_bordo();

    c.addElement(paragrafo("PUNTO B (Q. GEN. ABIT.)",font_bold));

    p=riga();
    p.add(new Chunk("OHM = ",font_normale));
    valore(p,numero(m.getPunto_b_ohm()),font_valore);
    c.addElement(p);

    p=riga();
    p.add(new Chunk("SEZ. CAVO = ",font_normale));
    valore(p,m.getPunto_b_sezione_cavo(),font_valore);
    c.addElement(p);

    misure.addCell(c);


    // Contatore M2

    c=cella_bordo();

    c.addElement(paragrafo("CONTATORE M2",font_bold));

    p=riga();
    si_no(p,writer,m.getContatore_m2(),font_normale);
    c.addElement(p);

    p=riga();
    p.add(new Chunk("SEZ. CAVO = ",font_normale));
    valore(p,m.getContatore_m2_sezione_cavo(),font_valore);
    c.addElement(p);

    misure.addCell(c);

    pdf.add(misure);


    // =====================================================
    // NOTE IMPIANTO ELETTRICO
    // =====================================================

    PdfPTable note_impianto=new PdfPTable(1);
    note_impianto.setWidthPercentage(100);
    note_impianto.setSpacingBefore(5);

    c=cella();

    c.addElement(campo("NOTE IMPIANTO ELETTRICO",m.getImpianto_note(),font_normale,font_valore));

    note_impianto.addCell(c);

    pdf.add(note_impianto);


    // =====================================================
    // COMPONENTI ESISTENTI
    // =====================================================

    PdfPTable componenti=new PdfPTable(1);
    componenti.setWidthPercentage(100);
    componenti.setSpacingBefore(5);

    c=cella_bordo();
    c.setPadding(8);

    String componenti_esistenti=testo(m.getComponenti_esistenti());

    boolean componenti_compilati=!componenti_esistenti.trim().equals("");

    boolean pannelli_presenti=InterventoModulo.is_selezionato(componenti_esistenti,"pannelli");
    boolean inverter_presente=InterventoModulo.is_selezionato(componenti_esistenti,"inverter");
    boolean batteria_presente=InterventoModulo.is_selezionato(componenti_esistenti,"batteria");


    // Pannelli esistenti

    componente_esistente(c,writer,"PANNELLI ESISTENTI",pannelli_presenti,componenti_compilati,m.getPannelli_esistenti_quantita(),m.getPannelli_esistenti_marca_modello(),"(FOTO FRONTE RETRO)",font_normale,font_valore);

    spazio(c,8);


    // Inverter esistente

    componente_esistente(c,writer,"INVERTER ESISTENTE",inverter_presente,componenti_compilati,m.getInverter_esistente_quantita(),m.getInverter_esistente_marca_modello(),"(FOTO GEN. + ETICHETTA)",font_normale,font_valore);

    spazio(c,8);


    // Batteria esistente

    componente_esistente(c,writer,"BATTERIA ESISTENTE",batteria_presente,componenti_compilati,m.getBatteria_esistente_quantita(),m.getBatteria_esistente_marca_modello(),"(FOTO GEN. + ETICHETTA)",font_normale,font_valore);

    componenti.addCell(c);

    pdf.add(componenti);


    // =====================================================
    // POSIZIONAMENTO NUOVI COMPONENTI
    // =====================================================

    PdfPTable posizionamento=new PdfPTable(1);
    posizionamento.setWidthPercentage(100);
    posizionamento.setSpacingBefore(8);

    c=cella();

    c.addElement(campo("POSIZIONAMENTO NUOVO INVERTER",m.getPosizione_inverter(),font_normale,font_valore));

    spazio(c,8);

    c.addElement(campo("POSIZIONAMENTO NUOVA BATTERIA",m.getPosizione_batteria(),font_normale,font_valore));

    spazio(c,8);

    c.addElement(campo("POSIZIONAMENTO COLONNINA RICARICA",m.getPosizione_colonnina(),font_normale,font_valore));

    posizionamento.addCell(c);

    pdf.add(posizionamento);


    // =====================================================
    // CALATA STRINGHE
    // =====================================================

    PdfPTable calata=new PdfPTable(1);
    calata.setWidthPercentage(100);
    calata.setSpacingBefore(3);

    c=cella();

    p=riga();

    p.add(new Chunk("CALATA STRINGHE   ",font_etichetta));

    opzione(p,writer,m.getCalata_stringhe(),"esterna","ESTERNA",font_normale);
    opzione(p,writer,m.getCalata_stringhe(),"interna","INTERNA",font_normale);

    opzione(p,writer,m.getCalata_stringhe_forare(),"si","NECESSARIO FORARE",font_normale);
    opzione(p,writer,m.getCalata_stringhe_forare(),"no","NON FORARE",font_normale);

    c.addElement(p);

    c.addElement(campo("NOTE",m.getCalata_stringhe_note(),font_normale,font_valore));

    calata.addCell(c);

    pdf.add(calata);


    // =====================================================
    // CONNESSIONE INTERNET
    // =====================================================

    PdfPTable internet=new PdfPTable(1);
    internet.setWidthPercentage(100);
    internet.setSpacingBefore(3);

    c=cella();

    p=riga();

    p.add(new Chunk("CONNESS. INTERNET   ",font_etichetta));

    opzione(p,writer,m.getInternet_tipologia(),"wifi","WIFI",font_normale);
    opzione(p,writer,m.getInternet_wifi(),"forte","FORTE",font_normale);
    opzione(p,writer,m.getInternet_wifi(),"debole","DEBOLE",font_normale);
    opzione(p,writer,m.getInternet_tipologia(),"segnale_2_4","SEGNALE 2.4 GHz",font_normale);
    opzione(p,writer,m.getInternet_tipologia(),"via_cavo","VIA CAVO",font_normale);
    opzione(p,writer,m.getInternet_tipologia(),"assente","ASSENTE",font_normale);

    c.addElement(p);

    c.addElement(campo("NOTE",m.getInternet_note(),font_normale,font_valore));

    internet.addCell(c);

    pdf.add(internet);


    // =====================================================
    // FUNZIONE BACKUP
    // =====================================================

    PdfPTable backup=new PdfPTable(1);
    backup.setWidthPercentage(100);
    backup.setSpacingBefore(3);

    c=cella();

    p=riga();

    p.add(new Chunk("FUNZIONE BACKUP   ",font_etichetta));

    opzione(p,writer,m.getBackup_tipologia(),"tutta_casa","TUTTA LA CASA",font_normale);
    opzione(p,writer,m.getBackup_tipologia(),"parziale","PARZIALE",font_normale);

    c.addElement(p);

    c.addElement(campo("NOTE",m.getBackup_note(),font_normale,font_valore));

    backup.addCell(c);

    pdf.add(backup);


    // =====================================================
    // EVENTUALI LAVORI A CARICO DEL CLIENTE
    // =====================================================

    PdfPTable lavori=new PdfPTable(1);
    lavori.setWidthPercentage(100);
    lavori.setSpacingBefore(5);

    c=cella();

    c.addElement(paragrafo("EVENTUALI LAVORI A CARICO DEL CLIENTE",font_bold));

    if(testo(m.getLavori_carico_cliente()).trim().equals("")){
        c.addElement(paragrafo("________________________________________________________________________________________",font_normale));
    }else{
        c.addElement(paragrafo(m.getLavori_carico_cliente(),font_valore));
    }

    lavori.addCell(c);

    pdf.add(lavori);


    // =====================================================
    // POTENZA CONTATORE E STIMA GIORNI
    // =====================================================

    PdfPTable riepilogo=new PdfPTable(new float[]{45,55});
    riepilogo.setWidthPercentage(100);
    riepilogo.setSpacingBefore(5);


    // Potenza contatore esistente

    c=cella();

    p=riga();

    p.add(new Chunk("POTENZA CONTATORE ESISTENTE ",font_normale));
    valore(p,numero(m.getContatore_potenza_esistente()),font_valore);
    p.add(new Chunk(" kW",font_normale));

    c.addElement(p);

    riepilogo.addCell(c);


    // Stima giorni lavoro

    c=cella();

    p=riga();

    p.add(new Chunk("STIMA N. GIORNI NECESSARI PER FINE LAVORI ",font_normale));
    valore(p,numero(m.getStima_giorni_lavoro()),font_valore);

    c.addElement(p);

    riepilogo.addCell(c);

    pdf.add(riepilogo);


    // =====================================================
    // DATA E FIRME
    // =====================================================

    PdfPTable firme=new PdfPTable(new float[]{20,40,40});
    firme.setWidthPercentage(100);
    firme.setSpacingBefore(8);


    // Data

    c=cella();

    c.addElement(paragrafo("DATA",font_bold));

    spazio(c,8);

    String data_firma=data_it(m.getData_sopralluogo());

    c.addElement(paragrafo(data_firma.equals("")?"____________":data_firma,font_valore));

    firme.addCell(c);


    // =====================================================
    // FIRMA TECNICO
    // =====================================================

    String firma_tecnico="";

    String id_tecnico_caposquadra=Utility.getIstanza().query_select("SELECT id_tecnico FROM intervento_tecnico WHERE id_intervento="+Utility.is_null(i.getId())+" ORDER BY id ASC LIMIT 1", "id_tecnico");

    if(id_tecnico_caposquadra!=null && !id_tecnico_caposquadra.equals(""))
        firma_tecnico=Utility.elimina_null(Utility.getIstanza().query_select("SELECT firma FROM soggetto WHERE id="+Utility.is_null(id_tecnico_caposquadra), "firma"));

    if(!firma_tecnico.equals("")){

        try(java.io.InputStream is=application.getResourceAsStream("/allegati/"+firma_tecnico)){

            if(is!=null){

                java.io.ByteArrayOutputStream buffer=new java.io.ByteArrayOutputStream();

                byte[] bytes=new byte[4096];
                int n;

                while((n=is.read(bytes))!=-1)
                    buffer.write(bytes,0,n);

                firma_tecnico=java.util.Base64.getEncoder().encodeToString(buffer.toByteArray());

            }else{
                firma_tecnico="";
            }

        }catch(Exception ex){
            System.out.println("Errore caricamento firma tecnico: "+ex.getMessage());
            firma_tecnico="";
        }
    }

    firme.addCell(cella_firma("FIRMA TECNICO",firma_tecnico,font_bold));


    // Firma cliente

    firme.addCell(cella_firma("FIRMA CLIENTE",i.getFirma_cliente(),font_bold));

    pdf.add(firme);


    // =====================================================
    // VERSIONE DOCUMENTO - PIEDE PAGINA
    // =====================================================

    ColumnText.showTextAligned(writer.getDirectContent(),Element.ALIGN_RIGHT,new Phrase("VERS. 2026-1",font_piccolo),pdf.right(),15,0);

%>