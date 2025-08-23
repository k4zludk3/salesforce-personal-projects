public class TrailHeadQueableClass implements Queueable{
	
    List<Contact> contacts;
    
    public TrailHeadQueableClass(List<Contact> ctts){
        contacts = ctts;
    }
    
    public void execute(QueueableContext context){
        
        //do some process logic
        //Example
        /*for (Contact con: contacts) {
            String response = anotherClass.calloutMethod(con.Id, //Could be a callout web service, process large number of records etc.
                    con.FirstName,
                    con.LastName,
                    con.Email);*/
    }
    
}