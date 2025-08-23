public class AddPrimaryContact implements Queueable{
	
    public Contact contacts;
    public String state;
    
    public AddPrimaryContact(Contact c, String s){
        this.contacts = c;
        this.state = s;
    }
    
    public void execute(QueueableContext context){
        List<Contact> contactToCreate = new List<Contact>();
        for(Account acc : [SELECT Id, (SELECT Id, FirstName, LastName FROM Contacts) FROM Account WHERE BillingState =: state LIMIT 200]){
            Contact ctt = contacts.clone(false, false, false, false);
            ctt.AccountId = acc.Id;
            contactToCreate.add(ctt);
        }
        
        if(contactToCreate.size() > 0){
            insert contactToCreate;
        }
    }
}