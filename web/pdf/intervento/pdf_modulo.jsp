<%@page import="java.io.ByteArrayOutputStream"%>
<%@page import="com.itextpdf.text.Font"%>
<%@page import="com.itextpdf.text.PageSize"%>
<%@page import="com.itextpdf.text.BaseColor"%>
<%@page import="com.itextpdf.text.pdf.PdfWriter"%>
<%@page import="com.itextpdf.text.Document"%>
<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="utility.Utility"%>
<%@page import="beans.Intervento"%>
<%@page import="beans.InterventoModulo"%>
<%@page import="beans.Soggetto"%>
<%@page contentType="application/pdf" pageEncoding="UTF-8" trimDirectiveWhitespaces="true"%>
<%
    Soggetto utente=(Soggetto)session.getAttribute("utente");

    if(utente==null){
        response.sendError(403,"Sessione scaduta");
        return;
    }

    String id_intervento_modulo=Utility.elimina_null(request.getParameter("id_intervento_modulo"));
    if(!id_intervento_modulo.matches("[1-9][0-9]*")){
        response.sendError(400,"ID modulo non valido");
        return;
    }

    InterventoModulo m=GestioneIntervento.getIstanza().get_intervento_modulo(id_intervento_modulo);
    if(m==null || Utility.elimina_null(m.getId()).equals("")){
        response.sendError(404,"Modulo non trovato");
        return;
    }

    String id_intervento=m.getId_intervento();
    Intervento i=GestioneIntervento.getIstanza().get_intervento(id_intervento);

    if(i==null || Utility.elimina_null(i.getId()).equals("")){
        response.sendError(404,"Intervento non trovato");
        return;
    }


    response.setContentType("application/pdf");
    response.setHeader("Content-Disposition","inline; filename=sopralluogo_"+i.getSottotipologia().toLowerCase()+"_"+id_intervento+".pdf");

    ByteArrayOutputStream baos=new ByteArrayOutputStream();

    Document pdf=new Document(PageSize.A4,30,30,25,25);
    PdfWriter writer=PdfWriter.getInstance(pdf,baos);

    pdf.open();

    BaseColor AZZURRO=new BaseColor(0,145,190);
    BaseColor GRIGIO=new BaseColor(110,110,110);
    BaseColor GRIGIO_CHIARO=new BaseColor(240,244,248);
    BaseColor BORDO=new BaseColor(180,180,180);

    Font font_normale=new Font(Font.FontFamily.HELVETICA,9,Font.NORMAL,BaseColor.BLACK);
    Font font_piccolo=new Font(Font.FontFamily.HELVETICA,7,Font.NORMAL,BaseColor.DARK_GRAY);
    Font font_bold=new Font(Font.FontFamily.HELVETICA,9,Font.BOLD,BaseColor.BLACK);
    Font font_titolo=new Font(Font.FontFamily.HELVETICA,10,Font.BOLD,AZZURRO);
    Font font_intestazione=new Font(Font.FontFamily.HELVETICA,12,Font.BOLD,BaseColor.BLACK);
    Font font_valore=new Font(Font.FontFamily.HELVETICA,9,Font.BOLD,BaseColor.BLACK);

    request.setAttribute("utente",utente);
    request.setAttribute("id_intervento",id_intervento);
    request.setAttribute("id_intervento_modulo",id_intervento_modulo);
    request.setAttribute("intervento",i);
    request.setAttribute("modulo",m);

    request.setAttribute("pdf",pdf);
    request.setAttribute("writer",writer);

    request.setAttribute("AZZURRO",AZZURRO);
    request.setAttribute("GRIGIO",GRIGIO);
    request.setAttribute("GRIGIO_CHIARO",GRIGIO_CHIARO);
    request.setAttribute("BORDO",BORDO);

    request.setAttribute("font_normale",font_normale);
    request.setAttribute("font_piccolo",font_piccolo);
    request.setAttribute("font_bold",font_bold);
    request.setAttribute("font_titolo",font_titolo);
    request.setAttribute("font_intestazione",font_intestazione);
    request.setAttribute("font_valore",font_valore);
%>
<% if(i.is_idraulico()){%>
    <jsp:include page="_pagina1_idraulico.jsp"/>
    <%pdf.newPage();%>
    <jsp:include page="_pagina2_idraulico.jsp"/>
<%}%>

<% if(i.is_elettrico()){%>
    <jsp:include page="_pagina1_elettrico.jsp"/>
    <%pdf.newPage();%>
    <jsp:include page="_pagina2_elettrico.jsp"/>
<%}%>
<%
    pdf.close();

    byte[] pdfBytes=baos.toByteArray();

    response.setContentLength(pdfBytes.length);

    out.clearBuffer();
    response.getOutputStream().write(pdfBytes);
    response.getOutputStream().flush();

    return;
%>