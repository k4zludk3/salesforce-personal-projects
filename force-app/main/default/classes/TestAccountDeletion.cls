@isTest
private class TestAccountDeletion {

    //Method to test deletion account with one opportunity.
    @isTest static void TestDeleteAccountWithOneOpp () {
        //Data setup
        //Add an account with an opportunity, and then try to delete it.
		Account[] accts = TestDataFactory.CreateAcctsWithOpportunity(1, 1); //Method of a class utility for add Account with Opportunity
        
		//Perform Test
		Test.startTest();
        //Create an variable of type Delete that receive the return of method of Database perform -'Database.DeleteResult delResult'
        //Database Methods Delete, wich provides DML operation - 'Database.Delete(accts[0], false);'
        Database.DeleteResult delResult = Database.Delete(accts[0], false); 
        Test.stopTest();
        
        //Verify
        //In this case the deletion should have been stoped to the trigger,
        //so verify if we got back an error
        System.assert(!delResult.isSuccess());
        System.assert(delResult.getErrors().size () > 0);
        System.assertEquals('Cannot delete account with related opportunities', delResult.getErrors()[0].getMessage());
       
    }
    
    //Method to test the deletion of account with no opportunity
    @isTest static void TestDeleteAccountWithNoOppts() {
        
        //Create a variable Array to receive return of result from class utility TestDataFactory
        Account[] accts = TestDataFactory.CreateAcctsWithOpportunity(1, 0);
        
        //Perform Test
        Test.startTest();
        //Create an object of class Database to receive the return of result perform to method Database.Delete.
        Database.DeleteResult result = Database.Delete(accts[0], false); 
        Test.stopTest();
        
        //Verify that the deletion was successful
        System.assert(result.isSuccess()); //System.assert is a method for verify if conditions are meeting.      
    }
    
    //Method to test the deletion of bulk accounts with one opportunitty
    @isTest static void TestDeletionBulkAccountWithOneOppt() {
        
        //Create a variable Array to receive the return of result from method of utility class
        Account[] acct = TestDataFactory.CreateAcctsWithOpportunity(200, 1);
        
        //Perform Test
        Test.startTest();
        //Create an object of class Database to receive the return of result from method Database.Delete
        Database.DeleteResult[] result = Database.Delete(acct, false);       
        Test.stopTest();
        
        //Verify Conditions of perform Delete
        //In this case the deletion should have been stopped by the trigger,
        // so check that we got back an error.
        //For each element in object of Database.DeleteResult 'result' do something...
        FOR(Database.DeleteResult dr: result) {
            System.assert(!dr.isSuccess()); //System.assert is a method to verify if conditions are metting
            System.assert(dr.getErrors().size() > 0);
            System.assertEquals('Cannot delete account with related opportunities.', dr.getErrors()[0].getMessage());
        }
    }
        
        //Method to test the deletion for bulk account with no opportunity.
        @isTest static void TestDeleteBulkAccountsWithNoOppts() {
            //Create a variable Array to receive the result of method from utility class 'TestDataFactory'
            Account[] acct = TestDataFactory.CreateAcctsWithOpportunity(200, 0);
            
            //Perform Test
            Test.startTest();
            //Create an object of class Database to receive the return of result from Database.Delete
            Database.DeleteResult[] result = Database.Delete(acct, false);
            Test.stopTest();
            
            //Verify Condition of perform Delete
            //For each element in the object DeleteResult 'result' do something...
            FOR(Database.DeleteResult dr : result) {
                System.assert(dr.isSuccess());
            }
        }
    
    
}