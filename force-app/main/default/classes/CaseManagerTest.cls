@isTest
private class CaseManagerTest {

    @isTest static void testeGetCaseById(){
                
        String instanceOrg = 'https://bebetter-dev-ed.my.salesforce.com/Cases/';
        Id recordID = createTestRecord();
        
        //Set up a test Request - requestURI and HttpMethod
        RestRequest request = new RestRequest();
        request.requestURI = instanceOrg + recordID;
        request.httpMethod = 'GET';
        
        //Obtain Context Request - RestContext
        RestContext.request = request;
        
        //Call the method for test
        Case thisCase = CaseManager.getCaseById();
        
        //Assert Conditions
        System.assert(thisCase != null); 
        System.assertEquals('Test Case', thisCase.Subject);      
    }
    
    @isTest static void testCreateCase(){
        
        //Call the method for Test
        Id recordID = CaseManager.createCase('Test Case', 'Working', 'Phone','low');
        
        //Assert Conditions
        System.assert(recordID != null);
        
        Case thisCaseTest = [SELECT Id, Subject, Status, Origin, Priority FROM Case WHERE ID =: recordID];
        System.assertEquals('Test Case', thisCaseTest.Subject);
        
    }
    
    @isTest static void testDeleteCase(){
              
        String instanceOrg = 'https://bebetter-dev-ed.my.salesforce.com/Cases/';
        Id recordID = createTestRecord();
        
        //Set up test Request -  requestURI, HttpMethod
        RestRequest request = new RestRequest();
        request.requestURI = instanceOrg + recordID ;
        request.httpMethod = 'GET';
        
        //Obtain Rest Request Context
        RestContext.request = request;
        
        //Call the method for test
        CaseManager.deleteCase();
        List<Case> cases = [SELECT Id FROM Case WHERE Id =: recordID];
        
        //Assert Conditions
        System.assert(cases.size() == 0);
        
    }
    
    @isTest static void testUpsertCase(){
       
        //1º First Test > Id null - New Record
        Id thisCaseTestId1 = CaseManager.upsertCase('Test Case', 'Working', 'Phone', 'Low', null);
       
        Case thisCaseTest1 = [SELECT Subject, Status, Origin, Priority FROM Case WHERE Id =: thisCaseTestId1];
                     
        //Verify Assert Conditions
        System.assert(thisCaseTestId1 != null);
        System.assertEquals(thisCaseTest1.Subject, 'Test Case');
        
        //2º Second Test > Id existing 
        Id thisCaseTestId2 = CaseManager.upsertCase('Test Case Updated', 'Working', 'Phone', 'Low', thisCaseTestId1);
        
        Case thisCaseTest2 = [SELECT Subject, Status, Origin, Priority FROM Case WHERE Id =: thisCaseTestId2];
        
        //Verify Assert Conditions
        System.assertEquals(thisCaseTestId1, thisCaseTestId2);
        System.assert(thisCaseTest2 != null);
        System.assertEquals(thisCaseTest2.Subject, 'Test Case Updated');
              
    }
    
    @isTest static void testUpdateCaseFields(){
        
        String instanceOrg = 'https://bebetter-dev-ed.my.salesforce.com/Cases/';
        Id recordID = createTestRecord();
        
        //Set up tet Request - requestURI, Http Method, Header, Body
        RestRequest request = new RestRequest();
        request.requestURI = instanceOrg + recordID;
        request.httpMethod = 'Patch';
        request.addHeader('Content-Type', 'application/json');
        //Blob.valueOf > Parse String to Blob (A collection of binary data. Generally, the body of a document is a Blob)
        request.requestBody = Blob.valueOf('{"status":"Escaleted"}');
        
        //Set up Rest Request Context
        RestContext.request = request;
        
        //Call the method for test
        Id caseTestId = CaseManager.updateCaseFields();
        Case caseTest = [SELECT Subject, Status FROM Case WHERE Id =: caseTestId];
        
        //Verify Assert Conditions
        System.assert(caseTestId != null);
        System.assert(caseTest != null);
        System.assertEquals(caseTest.Status, 'Escaleted');
               
    }
    
    
    //Helper Method
    static Id createTestRecord(){
        Case testCase = new Case(Subject='Test Case', Status='Working', Origin='Phone', Priority='Low');
        insert testCase;
        return testCase.Id;
    }
    
}