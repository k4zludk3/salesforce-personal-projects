public class ContactAndLeadSearch {

    public static List<List<SObject>> searchContactsAndLeads(String str1) 
    {
        return[FIND 'Smith' IN ALL FIELDS
              RETURNING Contact(FirstName, LastName WHERE FirstName = :str1 OR LastName = :str1 ), 
              Lead(FirstName, LastName WHERE FirstName = :str1 OR LastName = :str1)];
        
        //Outra lógica para retornar os valores
        /* 
			List<List<sObject>> searchList = [FIND 'Smith' IN ALL FIELDS
											  RETURNING Contact(FirstName, LastName WHERE FirstName = :str1 OR LastName = :str1),
											  Lead(FirstName, LastName WHERE FirstName = :str1 OR LastName = :str1)];
			return searchList;
        */
    }
    
}