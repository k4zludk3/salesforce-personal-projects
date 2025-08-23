@isTest
public class LeadProcessorTest {

    @testSetup //Setup records for use in methods of test class
    static void testSetup(){
        List<Lead> leadToAdd = new List<Lead>();
    	for(integer i=0; i<200; i++){
        	leadToAdd.add(new Lead(FirstName = 'Batch ' + i,
                                   LastName = 'Test Lead',
                                  Company = 'Company Test ' + i));
    	}
        insert leadToAdd;
    }
    
    @isTest
    static void testLeadBatch(){
        
        List<Lead> leadAssert = [SELECT Id, LeadSource FROM Lead WHERE FirstName LIKE 'Batch%' LIMIT 1];
        
        Test.startTest();
        LeadProcessor batchLead = new LeadProcessor();
        Database.executeBatch(batchLead);
        Test.stopTest();
        
        System.assert(!leadAssert.isEmpty());
    }
}