public with sharing class AccountBO {

    private static final AccountBO instance = new AccountBO();
    
    private AccountBO(){
        
    }
       
    public static AccountBO getInstance(){
        return instance;
    }
    
    public static Account insertNewAccount(String Name) {
        
       Account acct = new Account();
       acct.Name = Name;
       
        try{  
            insert acct;    
            return acct;  
        }
        //Se caso houve falha na operação, retornar null
        catch (DmlException error)
        {
           acct.AddError('Não foi possível inserir a conta' + error);
           return null;
        }    
	}
    
    public static void CreateNewOpportunity(List<Account> accts){
        
        List<Opportunity> lstOpptInsert = new List<Opportunity>();
        
        for(Account acct : accts){
            Opportunity oppt = new Opportunity();
            oppt.Name = acct + ' Opportunity';
            oppt.AccountId = acct.Id;
            oppt.StageName = 'Prospecting';
            oppt.CloseDate = System.today().addMonths(1);
            lstOpptInsert.add(oppt);
        }       
        
        insert lstOpptInsert;
    }
    
    public static void createNewRelatedOpportunity(Map<Id,Account> mapNewAccts){
        
          List<Opportunity> lstOpptInsert = new List<Opportunity>();
          Set<Id> setIdAcct = mapNewAccts.keySet();
        	
           //Select nas contas que não tem oportunidades
           for(Account acct : [SELECT Id, Name 
                               FROM Account
                               WHERE Id IN : setIdAcct
                               AND Id NOT IN (SELECT AccountId FROM Opportunity)]){
                                   
             Opportunity newOppt = new Opportunity();
             newOppt.AccountId = acct.Id;
             newOppt.Name = acct.Name + ' Opportunity';                               
             newOppt.CloseDate = System.today().addMonths(1);
             newOppt.StageName = 'Prospecting';
                                   
             lstOpptInsert.add(newOppt);                      
          }
    
           if(lstOpptInsert.size() > 0){
               insert lstOpptInsert;
           } 
    }
        
}