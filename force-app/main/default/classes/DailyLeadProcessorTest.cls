@isTest
public class DailyLeadProcessorTest {

    public static String cronExp = '0 0 0 15 3 ? 2018';
    
    @testSetup
    public static void setupTest(){
        
        List<Lead> leads = new List<Lead>();
        
        for(integer i=0; i<200; i++){
            leads.add(new Lead(FirstName = 'Schedule LeadSource ' + i,
                                   LastName = 'Test Lead',
                                  Company = 'Company Test ' + i));
        }
        
        insert leads;
        
    }
    
    static testMethod void testDailyLeadProcessor(){
                               
        test.startTest();
        String jobId = System.schedule('Schedule Test Class',
                                       cronExp, 
                                       new DailyLeadProcessor());
        test.stopTest();
        
        List<Lead> leads = [SELECT Id, LeadSource FROM Lead WHERE LeadSource = 'DreamForce'];
        
        System.assert(!leads.isEmpty());
    }
    
}