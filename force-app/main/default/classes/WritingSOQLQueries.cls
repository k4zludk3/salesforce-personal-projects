public class WritingSOQLQueries {

    public static void InsertData() 
    {
        //Create a sObject from Account and insert values by Parameters
        Account acct = new Account (Name = 'SFDC Computing', Phone='(415)555-1212', NumberOfEmployees=50, BillingCity='San Francisco');
        //DML Insert - sObject acct
        insert acct;
        
        //After DML insert, the register receive an ID
        //Get this ID
        ID acctID = acct.ID;
        
        //Add a Contact to this Account, that was inserted by sObject acct
        Contact con = new Contact (FirstName='Carol',LastName='Ruiz', Phone='(415)555-1212', Department='Wingo', AccountId = acctID);
        insert con;
        
        //Add account with no contact
        Account acct2 = new Account ( Name='The SFDC Query Man', Phone='(310)555-1213', NumberOfEmployees=50, BillingCity='Los Angeles', Description='Expert in wing technologies.');
        insert acct2;
    }
    
    public static void QuerieConditions() 
    {
        //Create a sObject from Account of type Array
        //and assign a Query for the sObject
        Account[] accts = [SELECT Name,Phone FROM Account 
                           WHERE (Name = 'SFDC Computing' AND NumberofEmployees>25)
                           ORDER BY Name
                           LIMIT 10];
        System.debug(accts.size() + ' account(s) returned');
        System.debug(accts);
    }
    
    public static void RelatedObjectsQueries() 
    {
        //Create an sObject from Accoun of type Array
        //and assign a Querie for it
        Account[] acctsWithContacts = [SELECT Name,(SELECT FirstName, LastName FROM Contacts) FROM Account
                                      WHERE Name = 'SFDC Computing'];
        //Get the child record
        //Create a sObject from Contact (Object Child on Relationship between Account and Contact)
        //and assign a sObject from type Account (acctsWithContacts)
        Contact[] cts = acctsWithContacts[0].Contacts;
        System.debug('Name of first associetade contact: ' + cts[0].FirstName + ', ' +cts[0].LastName);
    }
    
    public static void LoopForQueries() 
    {
       //Insert values on object Account by Array  
        insert new Account[]{new Account(Name = 'For Loop 1'),
            				 new Account(Name = 'For Loop 2'),
            			     new Account(Name = 'For Loop 3')};   
                                
       Integer i = 0;
       Integer j = 0;
        
       //The syntax of a SOQL for loop is 
        //for (variable : [soql_querie]) { code_block }

        for (Account[] tmp : [SELECT Id FROM Account WHERE Name LIKE 'For Loop _']) {
            j = tmp.size();
            i++;
        }
        
        System.assertEquals(3,j);
        System.assertEquals(1,i);
    }
    
}