package com.complaint.util;

import java.util.Properties;
import javax.mail.*;
import javax.mail.internet.*;

public class SendEmail {

    public static boolean sendEmail(String to, String subject, String body) {
//    		Class.forName("javax.mail.Authenticator");
//        final String senderEmail = "jatinmourya22@gamil.com";   // sender mail
//        final String appPassword = "lpjgoggavyujemcu";      // 16-digit App Password

//        Properties props = new Properties();
//
//        props.put("mail.smtp.host", "smtp.gmail.com");
//        props.put("mail.smtp.port", "587");
//        props.put("mail.smtp.auth", "true");
//        props.put("mail.smtp.starttls.enable", "true");
//
//        Session session = Session.getInstance(props,
//                new javax.mail.Authenticator() {
//                    protected PasswordAuthentication getPasswordAuthentication() {
//                        return new PasswordAuthentication(senderEmail, appPassword);
//                    }
//                });
        Properties props = new Properties();
        props.put("mail.smtp.auth", "true");
        props.put("mail.smtp.starttls.enable", "true");
        props.put("mail.smtp.host", "smtp.gmail.com");
        props.put("mail.smtp.port", "587");
        // Optional: see SMTP dialog in logs
        // props.put("mail.debug", "true");

        final String senderEmail = "jatinmourya22@gmail.com";
        final String appPassword = "lpjgoggavyujemcu"; // 16 chars, no spaces

        Session session = Session.getInstance(props, new javax.mail.Authenticator() {
            protected PasswordAuthentication getPasswordAuthentication() {
                return new PasswordAuthentication(senderEmail, appPassword);
            }
        });



        try {
            Message message = new MimeMessage(session);
            message.setFrom(new InternetAddress(senderEmail));
            message.setRecipients(
                    Message.RecipientType.TO,
                    InternetAddress.parse(to)
            );
            message.setSubject(subject);
            message.setText(body);

            Transport.send(message);

            System.out.println("Email sent successfully to " + to);
            return true;

        } catch (Exception e) {
            e.printStackTrace();
            return false;
        }
    }
}
