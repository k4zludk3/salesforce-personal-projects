public with sharing class EmailManager {

    public static void sendMail(String address, String subject, String body) {
        
        //Criar um Objeto da Classe Messaging.SingleEmailMessage para montar Email
        Messaging.SingleEmailMessage mail = new Messaging.SingleEmailMessage();
        String[] toAddresses = new String[] {address};
        mail.setToAddresses(toAddresses);
        mail.setSubject(subject);
        mail.setPlainTextBody(body);
        
        // Passar o Email montado para um Método da Classe Messaging(Messaging.sendEmail(Parâmetro Array)) e Guardar o Retorno do Método em um Array
        Messaging.SendEmailResult[] results = Messaging.sendEmail(new Messaging.SingleEmailMessage[] { mail });
        
        // Método para Avaliar o Retorno do Método executado (Messaging.sendEmail(Parâmetro Array));
        inspectResults(results);
    }
    
    private static Boolean inspectResults(Messaging.SendEmailResult[] results) {
        Boolean sendResult = true;
        
        // Iteração (For each) 
        // In this class, the methods send only one email, so should have only one result.
        for (Messaging.SendEmailResult res : results) {
            
            if (res.isSuccess()) {
                System.debug('Email sent successfully');
            }
            else {
                sendResult = false;
                System.debug('The following errors occurred: ' + res.getErrors());                 
            }
        }
        
        return sendResult;
    }
}