public class AccountProcessor {
	
    public static boolean isFutureContext = false;
    
    @future
    public static void countContacts(Set<Id> setAccountIds){
        isFutureContext = true;
		
        List<Account> acctsAndContacts = [SELECT Id, (SELECT Id FROM Contacts) FROM Account WHERE Id IN : setAccountIds];
        
        List<Account> acctsToUpdate = new List<Account>();
        
        for(Account acct : acctsAndContacts){
            List<Contact> listContact = acct.contacts;
            acct.Number_of_Contacts__c = listContact.size();
			System.debug('# number of contacts > ' + listContact.size());
        }
        
        update acctsAndContacts;
        
        /*List<AggregateResult> agregateContasAndContatos = [SELECT AccountId, 
                                                  COUNT(Id) totalContacts 
                                                  FROM Contact 
                                                  WHERE AccountId IN :setAccountIds
                                                  GROUP BY AccountId];
        
        List<Account> accountsToUpdate = new List<Account>();
        for(AggregateResult aggregate : agregateContasAndContatos){
        	    accountsToUpdate.add(new Account(Id = (Id) aggregate.get('AccountId'),
                                             Number_of_Contacts__c = (Decimal) aggregate.get('totalContacts')));
        }
        
        update accountsToUpdate;*/
    }
}