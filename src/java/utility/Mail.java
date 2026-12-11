package utility;

import java.io.File;
import java.io.FileInputStream;
import java.util.ArrayList;
import java.util.Date;
import java.util.Properties;
import javax.activation.DataHandler;
import javax.activation.DataSource;
import javax.activation.FileDataSource;
import javax.mail.BodyPart;
import javax.mail.Message;
import javax.mail.MessagingException;
import javax.mail.Multipart;
import javax.mail.PasswordAuthentication;
import javax.mail.Session;
import javax.mail.Transport;
import javax.mail.internet.InternetAddress;
import javax.mail.internet.MimeBodyPart;
import javax.mail.internet.MimeMessage;
import javax.mail.internet.MimeMultipart;
import javax.mail.internet.MimeUtility;

public class Mail {
    public static String invia_mail_completo(ArrayList<String> destinatari, ArrayList<String> cc, ArrayList<String> ccn, String oggetto_mail, String testo_mail, ArrayList<String> allegati) {
        String msg = "";
        try {

            final String email=Config.get("email").trim();
            final String password=Config.get("password");
            final String smtp_user=Config.get("smtp_user").trim();
            String smtp=Config.get("smtp_host").trim();
            String porta=Config.get("porta").trim();
            boolean ssl=Boolean.parseBoolean(Config.get("ssl").trim());
            boolean microsoftRelay=smtp.toLowerCase().endsWith(".mail.protection.outlook.com");

            if(email.equals("") || smtp.equals("") || porta.equals(""))
                return "Configurazione SMTP incompleta";

            if(!microsoftRelay && password.equals(""))
                return "Configurazione SMTP incompleta: password mancante";

            if (email.equals("") || smtp.equals("") || porta.equals(""))
                return "Configurazione SMTP incompleta";

            if (!microsoftRelay && password.equals(""))
                return "Configurazione SMTP incompleta: password mancante";

            // CONFIGURAZIONE SMTP
            Properties props = new Properties();

            // LOG INVIO
            System.out.println("===== INVIO EMAIL =====");
            System.out.println("Mittente: " + email);
            System.out.println("SMTP: " + smtp + ":" + porta);
            System.out.println("Destinatari A: " + destinatari);
            System.out.println("Destinatari CC: " + cc);
            System.out.println("Destinatari CCN: " + ccn);
            System.out.println("Oggetto: " + oggetto_mail);
            System.out.println("Numero allegati: " + (allegati != null ? allegati.size() : 0));
            

            props.put("mail.smtp.host", smtp);
            props.put("mail.smtp.port", porta);
            props.put("mail.smtp.auth", microsoftRelay ? "false" : "true");
            props.put("mail.smtp.ssl.enable", ssl && porta.equals("465") && !microsoftRelay ? "true" : "false");

            boolean starttls = microsoftRelay || (ssl && (porta.equals("587") || porta.equals("25") || porta.equals("2525")));

            props.put("mail.smtp.starttls.enable", String.valueOf(starttls));
            props.put("mail.smtp.starttls.required", String.valueOf(starttls));

            // FORZA TLS 1.2
            props.put("mail.smtp.ssl.protocols", "TLSv1.2");
            props.put("mail.smtp.connectiontimeout", "10000");
            props.put("mail.smtp.timeout", "10000");

            Session session2 = Session.getInstance(props, new javax.mail.Authenticator() {
                protected PasswordAuthentication getPasswordAuthentication() {
                    return new PasswordAuthentication(smtp_user, password);
                }
            });

            session2.setDebug(true);

            // CREAZIONE EMAIL
            MimeMessage message = new MimeMessage(session2);
            message.setSubject(oggetto_mail, "UTF-8");
            message.setFrom(new InternetAddress(email));

            StringBuilder elenco_destinatari = new StringBuilder();

            // DESTINATARI A
            if (destinatari != null) {
                for (String dest : destinatari) {
                    if (dest != null && !dest.trim().equals("")) {
                        message.addRecipient(Message.RecipientType.TO, new InternetAddress(dest.trim()));
                        elenco_destinatari.append(dest.trim()).append("; ");
                    }
                }
            }

            // DESTINATARI CC
            if (cc != null) {
                for (String ccAddress : cc) {
                    if (ccAddress != null && !ccAddress.trim().equals("")) {
                        message.addRecipient(Message.RecipientType.CC, new InternetAddress(ccAddress.trim()));
                        elenco_destinatari.append(ccAddress.trim()).append(" (CC); ");
                    }
                }
            }

            // DESTINATARI CCN
            if (ccn != null) {
                for (String bccAddress : ccn) {
                    if (bccAddress != null && !bccAddress.trim().equals("")) {
                        message.addRecipient(Message.RecipientType.BCC, new InternetAddress(bccAddress.trim()));
                    }
                }
            }

            // CONTROLLO DESTINATARI A
            if (message.getRecipients(Message.RecipientType.TO) == null || message.getRecipients(Message.RecipientType.TO).length == 0)
                return "Impossibile inviare: nessun destinatario principale";

            // CORPO EMAIL HTML
            MimeBodyPart messageBodyPart_testo = new MimeBodyPart();
            messageBodyPart_testo.setContent(testo_mail == null ? "" : testo_mail, "text/html; charset=UTF-8");

            Multipart multipart = new MimeMultipart();
            multipart.addBodyPart(messageBodyPart_testo);

            // ALLEGATI
            if (allegati != null && allegati.size() > 0) {
                for (String filename : allegati) {
                    if (filename == null || filename.trim().equals(""))
                        continue;

                    File file = new File(filename);
                    if (!file.exists() || !file.isFile())
                        return "Allegato non trovato: " + filename;

                    MimeBodyPart messageBodyPart_allegato = new MimeBodyPart();
                    DataSource source = new FileDataSource(file);
                    messageBodyPart_allegato.setDataHandler(new DataHandler(source));
                    messageBodyPart_allegato.setFileName(MimeUtility.encodeText(file.getName(), "UTF-8", null));
                    multipart.addBodyPart(messageBodyPart_allegato);
                }
            }

            message.setContent(multipart);
            message.setSentDate(new Date());
            message.saveChanges();
          
            // INVIO EMAIL
            Transport.send(message);
            msg = "Email inviata correttamente a:\n" + elenco_destinatari.toString();

        } catch (MessagingException ex) {
            GestioneErrori.errore("Mail", "Errore invia_mail_allegati", ex);
            msg = "Errore invio email: " + ex.getMessage();
            if (msg.contains("535"))
                msg = "Verifica i dati di accesso SMTP: autenticazione fallita";
        } catch (Exception ex) {
            GestioneErrori.errore("Mail", "Errore invia_mail_completa", ex);
            msg = "Errore invio email: " + ex.getMessage();
        }
        return msg;
    }
    
}