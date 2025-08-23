@isTest
private class TestRestrictContactByName {

    @isTest static void TestContactNameInvalid() {

		//Another way to declaration sObject of type List
       // List<Contact> lstCont = new List<Contact>();
       // Contact contt = new Contact (FirstName = 'Derick', LastName = 'INVALIDNAME');
       //  lstCont.add(contt);
 
       //Create a sObject from Contact and add data to insert.
        Contact contt = new Contact (FirstName = 'Derick', LastName = 'INVALIDNAME');
              
       	Test.startTest();
        Database.SaveResult sResult = Database.insert(contt, false);
        Test.stopTest();
        
        
        //Verify the result is assertEquals(conditions).
        System.assert(!sResult.isSuccess()); //Verify if the condition on parameters is satisfied - System.assert();
        System.assert(sResult.getErrors().size() > 0);
        System.assertEquals('The last name "INVALIDNAME" is not allowed for DML', sResult.getErrors()[0].getMessage());
    }
    
    /*
    @isTest static void TestContactNameValid() {
        //Create a sObject from Contact and add data to insert
        Contact contt = new Contact (FirstName = 'Derick', LastName = 'Jonas');
        insert contt;
        
        Test.startTest();
        Database.SaveResult svResult = Database.insert(contt, false); 
        //Database methods, provides methods that perform DML Operations and Mirror the DML statemente counterparts
        Test.stopTest();
        
        //Verify result of operation
        System.assert(svResult.isSuccess()); //Verify if the condition in the parameter is satisfied
        System.assertEquals(contt.Id, svResult.getId());       
    }
    */
}