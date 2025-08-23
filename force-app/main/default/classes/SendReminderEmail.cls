global class SendReminderEmail implements Database.Batchable<sObject>{

    global String query;
	global String subject;
	global String body;
    
    global SendReminderEmail(String q, String subj, String b){
        this.query = q;
        this.subject = subj;
        this.body = b;
    }
    
    global Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator(query);
    }
    
    global void execute(Database.BatchableContext bc, List<Speaker__c> scope){
        for(Speaker__c spk : scope){
            EmailManager.sendMail(spk.Email__c, this.subject, this.body);	
        }
    }
    
    global void finish(Database.BatchableContext bc){
        
    }
    
    //Execute Debug Anonymous
    //String q = 'SELECT First_Name__c, Last_Name__c, Email__c FROM Speaker__c WHERE Email__c != null';
	//SendReminderEmail batch = new SendReminderEmail(q, 'Final Reminder', 'The conference starts next Monday');
	//Database.executeBatch(batch);

}