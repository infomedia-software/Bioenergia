<%@page import="gestioneDB.GestioneIntervento"%>
<%@page import="beans.Intervento"%>
<%@page import="java.util.ArrayList"%>
<%@page import="beans.Soggetto"%>
<%@page import="enums.SoggettoTipologia"%>
<%@page import="gestioneDB.GestioneSoggetto"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    String email=Utility.elimina_null(request.getParameter("email")).trim();
    String id_intervento=Utility.elimina_null(request.getParameter("id_intervento")).trim();

    if(email.equals("") || id_intervento.equals("")){
        response.sendRedirect(Utility.url+"/ticket_login.jsp?errore=si");
        return;
    }

    String query=" intervento.email="+Utility.is_null(email)+" AND intervento.id="+Utility.is_null(id_intervento)+" AND intervento.stato='1'";
    ArrayList<Intervento> interventi=GestioneIntervento.getIstanza().ricerca_intervento(query, "", -1);
    if(interventi.size()==1){
        Intervento i=interventi.get(0);
        System.out.println("quii-->"+i.getId());
        session.setAttribute("id_intervento",id_intervento);
        response.sendRedirect(Utility.url+"/ticket_cliente.jsp?id_intervento="+i.getId());
        return;
    }else{
        response.sendRedirect(Utility.url+"/ticket_login.jsp?errore=si");
    }
%>