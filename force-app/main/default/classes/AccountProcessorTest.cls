@isTest
public class AccountProcessorTest {
	
    @isTest
    private static void TestCountContacts(){
        
        Account acct = new Account(Name = 'Test Account',
                                  Email__c = 'lucas_a.j@outlook.com');
        insert acct;
        
        Contact ctt = new Contact(FirstName = 'Contact ',
                                 LastName = acct.Name,
                                 AccountId = acct.Id);
        insert ctt;
        
        Set<Id> acctsId = new Set<Id>();
        acctsId.add(acct.Id);
        
        Test.startTest();
        AccountProcessor.countContacts(acctsId);
        Test.stopTest();
        
        Account acctAssert = [SELECT Id, Number_of_Contacts__c FROM Account WHERE Id IN : acctsId LIMIT 1];
        
        System.assertEquals(1, acctAssert.Number_of_Contacts__c);
        
    }  
}