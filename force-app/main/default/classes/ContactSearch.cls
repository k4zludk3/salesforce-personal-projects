public class ContactSearch {

    public static List<Contact> searchForContacts(String lastName, String mailPostalCode) {
               
		return [SELECT Name
               FROM Contact 
               WHERE LastName = :lastName AND MailingPostalCode = :mailPostalCode];
        
    }
    
}