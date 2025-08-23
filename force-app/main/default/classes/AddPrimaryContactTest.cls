@isTest
public class AddPrimaryContactTest {
	
    @testSetup
    static void setup(){
        //50 Account records for BillingState "NY" 
        List<Account> accts = new List<Account>();
        for(integer i=0; i < 50; i++){
            accts.add(new Account(Name='Test ' + i, Email__c = 'teste@teste.com', BillingState='NY'));
        }
        insert accts;
        accts.clear();
        //50 Account records for BillingState "CA"
        for(integer i=0; i < 50; i++){
            accts.add(new Account(Name='Test ' + i, Email__c = 'teste@teste.com', BillingState='CA'));
        }
        insert accts;
    }

    @isTest
    static void testAddPrimaryContact(){
        
        Contact ctt = new Contact(FirstName='Test',LastName='Queueable');
        
        Test.startTest();
        System.enqueueJob(new AddPrimaryContact(ctt, 'CA'));
        Test.stopTest();
        
        List<Account> acctsCreated = [SELECT Id, BillingState FROM Account WHERE BillingState LIKE 'CA'];
        
        System.assertEquals(50, acctsCreated.size());
    }
}