@isTest	
public class CustomControlTest {
	
    static testmethod void testAccount()
    {
        Account acct = new Account(Name='Test1', Phone='(510)555-8900', Industry = 'Testing');
        insert acct;
        
        Account queryAcct = [SELECT Name, Phone, Industry FROM Account WHERE Id =: acct.Id];
        
        System.assert(queryAcct != null);
    }
    
    @isTest static void testPageReference()
    {
        Account acct = new Account(Name='Teste1', Phone = '(510)800-9000', Industry = 'Testing');
        insert acct;
        
        PageReference redirectPage = new ApexPages.StandardController(acct).view();
        
        CustomControl objCM = new CustomControl();
        
        PageReference redirect = objCM.save();
        
        System.assertEquals(objCM.save() , redirect);
        System.assert(objCM.save() == redirect);
        
       // Account acct = objCM.save();
        
        
    }
}