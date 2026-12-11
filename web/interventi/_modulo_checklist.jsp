<%@page import="java.util.Map"%>
<%@page import="beans.InterventoModulo"%>
<%@page import="utility.Utility"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<%
    InterventoModulo m=(InterventoModulo)request.getAttribute("modulo");
    int totale=m.get_checklist_totale();
    int completate=m.get_checklist_completate();
    int percentuale=m.get_checklist_percentuale();
%>
<style>
    .modulo-checklist-voce{
    display:flex;
    align-items:center;
    gap:15px;
    width:100%;
    min-height:60px;
    padding:14px 16px;
    margin-bottom:10px;
    box-sizing:border-box;
    border:1px solid #dce3ec;
    border-radius:8px;
    background:#fff;
    cursor:pointer;
    text-align:left;
    transition:background-color .2s,border-color .2s;
}

.modulo-checklist-voce input[type="checkbox"]{
    width:24px;
    height:24px;
    min-width:24px;
    flex-shrink:0;
    margin:0;
    cursor:pointer;
    accent-color:#28a745;
}

.modulo-checklist-voce span{
    flex:1;
    min-width:0;
    font-size:15px;
    font-weight:400;
    line-height:1.5;
    overflow-wrap:anywhere;
}

.modulo-checklist-voce.selezionato{
    background:#eaf8ee;
    border-color:#82c995;
}

@media(max-width:767px){

    .modulo-checklist-voce{
        padding:15px 12px;
        gap:12px;
        min-height:65px;
    }

    .modulo-checklist-voce input[type="checkbox"]{
        width:28px;
        height:28px;
        min-width:28px;
    }

    .modulo-checklist-voce span{
        font-size:15px;
        line-height:1.5;
    }
}
label.modulo-checklist-voce{
    display:flex !important;
    flex-direction:row !important;
    align-items:center !important;
    justify-content:flex-start !important;
    gap:14px !important;
}

label.modulo-checklist-voce input[type="checkbox"]{
    display:block !important;
    position:static !important;
    width:26px !important;
    height:26px !important;
    min-width:26px !important;
    flex:0 0 26px !important;
    margin:0 !important;
    padding:0 !important;
    float:none !important;
    transform:none !important;
    align-self:center !important;
}

label.modulo-checklist-voce span{
    display:block;
    flex:1;
    margin:0 !important;
    padding:0 !important;
    line-height:1.5;
    text-align:left;
}
</style>

<div class="box intervento-form modulo-sezione" id="box_checklist">
    <h2 class="modulo-sezione-titolo"><i class="fa-solid fa-list-check" style="color:#28a745;"></i> Checklist Sopralluogo <i class="fa-solid fa-chevron-down modulo-freccia"></i></h2>
    <div class="modulo-sezione-contenuto">
        <div style="background:#f5f7fa;border-radius:6px;padding:15px;margin-bottom:15px;">
            <div style="display:flex;align-items:center;justify-content:space-between;gap:10px;">
                <strong>Avanzamento checklist</strong>
                <i class="fa-solid fa-clipboard-check" style="font-size:22px;color:#28a745;"></i>
            </div>

            <div id="checklist_avanzamento" style="margin-top:8px;color:#555;">
                <%=completate%> / <%=totale%> attività completate (<%=percentuale%>%)
            </div>

            <div class="modulo-progress" style="margin-bottom:0;">
                <div class="modulo-progress-bar" id="checklist_progress_bar" style="width:<%=percentuale%>%;"></div>
            </div>

        </div>

        <%
            int numero=0;
        for(Map.Entry<String,String> voce:m.get_checklist().entrySet()){
            numero++;
            boolean selezionata=m.is_checklist_selezionata(voce.getKey());
        %>

            <label class="modulo-checklist-voce <%=selezionata?"selezionato":""%>">
                <input type="checkbox" name="checklist" value="<%=voce.getKey()%>" <%=selezionata?"checked":""%> onchange="modifica_checkbox_modulo(this);">
                <span><%=voce.getValue()%></span>
            </label>

            <%if(m.is_idraulico() && "verifica_solare_termico".equals(voce.getKey())){%>
                <div style="padding:12px 15px;margin:0 0 15px 32px;background:#f5f7fa;border-radius:6px;">
                    <div style="font-weight:600;margin-bottom:10px;">Solare termico presente?</div>
                    <div class="modulo-si-no">
                        <label>
                            <input type="radio" name="solare_termico_presente" value="si" <%="si".equals(m.getSolare_termico_presente())?"checked":""%> onchange="modifica_intervento_modulo(this);"> SÌ
                        </label>
                        <label>
                            <input type="radio" name="solare_termico_presente" value="no" <%="no".equals(m.getSolare_termico_presente())?"checked":""%> onchange="modifica_intervento_modulo(this);"> NO
                        </label>
                    </div>
                </div>
            <%}%>

        <%}%>

        <div id="checklist_completata" style="display:<%=totale>0 && completate==totale?"block":"none"%>;padding:15px;margin-top:15px;background:#eaf8ee;border:1px solid #82c995;border-radius:6px;color:#198754;text-align:center;font-weight:600;">
            <i class="fa-solid fa-circle-check"></i> Tutte le attività della checklist sono state completate.
        </div>
    </div>
</div>