public with sharing class CustomListControl {

    private Account acct;
    
    public CustomListControl(ApexPages.StandardSetController controller){
        this.acct = (Account) controller.getRecord();
    }
    
    public ApexPages.StandardSetController acctRecords{
        
        get{
            if(acctRecords == null){
                acctRecords = new ApexPages.StandardSetController(Database.getQueryLocator([SELECT Name 
                                                                                               FROM Account 
                                                                                               WHERE Id 
                                                                                               NOT IN (SELECT AccountId FROM Opportunity WHERE isClosed = true)]
                                                                                          	));
            }
            return acctRecords;
        }
        
        private set;
        
    }
    
    public List<Account> getAccountPagination(){
        return (List<Account>) acctRecords.getRecords();
    }
    
}