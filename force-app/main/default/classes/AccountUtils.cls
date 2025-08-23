public class AccountUtils {

    public static List<Account> accountsByState(String state){
        //The method must return the ID and name of all Account 
        //objects that match the BillingState for the state abbreviation passed to the method.
    	return [SELECT Id, Name FROM Account WHERE BillingState =: state];
    
    }    
}