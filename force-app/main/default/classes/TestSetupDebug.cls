@isTest public class TestSetupDebug {

    
    @testSetup static void setupTest(){
        
        Account acct = new Account(Name = 'Testando Setup Debug');
        insert acct;
        
    }
    
    @isTest static void testDebug(){
        
        Account acct = [SELECT Id, Name FROM Account WHERE Name LIKE 'Testando Setup Debug'];
        System.debug('# ' + acct);
    }
}