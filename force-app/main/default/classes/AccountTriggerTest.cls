@isTest
private class AccountTriggerTest {

    @isTest static void TestCreateNewAccountInBulk(){
        
        List<Account> acctsInsert = new List<Account>();
        
        for(integer i=0; i < 200; i++){
            
            Account acct = new Account();
            acct.Name = 'Test Account Trailhead ' + i;
            acct.BillingState = 'CA';
            acctsInsert.add(acct);
        }
        
        Test.startTest();
        insert acctsInsert;
        Test.stopTest();
        
        List<Account> acctInserted = [Select Name, BillingState, ShippingState FROM Account WHERE Name LIKE 'Test Account Trailhead %'];
        System.assertEquals(200, acctInserted.size());
        for(Account acc : acctInserted){
            System.assertEquals('CA', acc.ShippingState);
        }
    }
    
}