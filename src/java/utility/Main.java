/*
 * To change this license header, choose License Headers in Project Properties.
 * To change this template file, choose Tools | Templates
 * and open the template in the editor.
 */
package utility;

import java.util.ArrayList;

/**
 *
 * @author david
 */
public class Main {
   public static void main(String[] args){
       //InviaSms.invia_sms("393480128610", "ciao come va");
       ArrayList<String> destinatari=new ArrayList<String>();
       ArrayList<String> cc=new ArrayList<String>();
       ArrayList<String> ccn=new ArrayList<String>();
       ArrayList<String> allegati=new ArrayList<String>();
       
       destinatari.add("davide.russo86@gmail.com");
       cc.add("scoprisalerno@gmail.com");
       ccn.add("assistenza@gestendo.it");
       
       String oggetto_mail="Test bioenergia";
       String testo_mail="Questa è una mail di prova";
       
       System.out.println(Mail.invia_mail_completo(destinatari, cc, ccn, oggetto_mail, testo_mail, allegati));
   }
}
