@isTest
public class TestDataFactory {

    //Create a Method with return by List<Account> and Two Parameters.
    public static List<Account> CreateAcctsWithOpportunity(Integer numAccts, Integer numOpptsPerAccts){
        
        //Create a variable List<Object> to add collections of values.
        List <Account> acctsList = new List<Account> ();
        
        //Variable Control Structure - FOR (to add accounts)
        for(integer i=0; i<numAccts; i++) {
            Account a = new Account (Name = 'Teste' + i);
            acctsList.add(a); //Method add - to add elements in the variable List
        }
	        insert acctsList; //DML Operation Insert.
        
        //Create a variable List<Object> to add collections of values.
        List <Opportunity> opptList = new List<Opportunity> ();
        
        //Variable Control Structure - FOR (to assign a variable "acct" the values of variable "acctsList").
        FOR (integer j=0; j<numAccts; j++) {
            Account acct = acctsList[j]; //Variable acct related with register on variable acctsList on the position of variable j.
           
            //Variable Control Structure - FOR (to add opportunity with accounts).
            FOR (integer k=0; k<numOpptsPerAccts; k++) {
                opptList.add(new Opportunity (Name=acct.Name + ' Opportunity' + k, 
                                             StageName= 'Prospecting', CloseDate=System.today().addMonths(1),
                                             AccountId= acct.Id));
            }
        }
        //Insert all opportunities for all accounts.
        insert opptList;
        
        return acctsList; //Return of values add on the variable acctsList.
        
        
    }
    
}