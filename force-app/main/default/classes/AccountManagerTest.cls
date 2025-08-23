@isTest
public class AccountManagerTest {

    @isTest static void testGetAccount(){
        
        Id recordAccountId = createTestAccount();
        String instanceOrg = 'https://bebetter-dev-ed.my.salesforce.com/services/apexrest/Accounts/'+ recordAccountId +'/contacts';

        //Set up test Request - requestURI, Http Method
        RestRequest request = new RestRequest();
        request.requestURI = instanceOrg;
        request.httpMethod = 'GET';
        
        //Set up Rest Request Context
     	RestContext.request = request;
        
        //Call the method for test
        Account accountTest = AccountManager.getAccount();
               
	    Contact contaTest = [SELECT AccountId, FirstName, LastName FROM Contact WHERE Account.id =: accountTest.Id LIMIT 1];    
        
        //Verify Assert Conditions
        System.assertEquals(accountTest.Id, contaTest.AccountId);
        
        System.assert(accountTest != null);
        System.assertEquals(accountTest.Name, 'Account Test');
        
        System.assert(contaTest != null);
        System.assertEquals(contaTest.LastName , 'Contact');
    }
    
    //Helper Method
    static Id createTestAccount(){
        
        Account acct = new Account(Name='Account Test', Industry='Industry Testing');
        insert acct;
        
        Contact ctt = new Contact(AccountId = acct.id, FirstName=acct.Name , LastName='Contact');
        insert ctt;
        
        return acct.id;
    }
    
}