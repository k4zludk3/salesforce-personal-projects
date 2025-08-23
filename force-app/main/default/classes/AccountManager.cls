@RestResource(urlMapping='/Accounts/*/contacts')
global with sharing class AccountManager {

    @HttpGet
    global static Account getAccount(){
        
        //Create a Request and Obtain the Context
        RestRequest request = RestContext.request;
        
        //Obtain record Id from the URL
        String accountId = request.requestURI.substringBetween('Accounts/','/contacts');
        Account acct = [SELECT Id, Name, (SELECT AccountId, FirstName, LastName FROM Contacts) FROM Account WHERE Id =: accountId];
        
        return acct;        
    }
    
}