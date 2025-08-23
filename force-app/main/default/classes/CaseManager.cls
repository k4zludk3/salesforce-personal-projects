@RestResource(urlMapping='/Cases/*')
global with sharing class CaseManager {

    //Method for GET data 
    @HttpGet
    global static Case getCaseById(){
        
        //Create and Obtain Request
        RestRequest request = RestContext.request;
        
        //get the caseId from the end of the URL
        String caseId = request.requestURI.substring(request.requestURI.lastIndexOf('/')+1);
        Case result = [SELECT CaseNumber, Subject, Status, Origin, Priority 
                       FROM Case
                       WHERE Id =: caseId];
        return result;
    }
    
    //Method for Create data
    @HttpPost
    global static ID createCase(String subject, String status, String origin, String priority){
    	Case thisCase = new Case(Subject = subject,
                                Status = status,
                                Origin = origin,
                                Priority = priority);
        insert thisCase;
        return thisCase.Id;
    }
    
    //Method for Delete data
    @HttpDelete
    global static void deleteCase(){
        
        //Create and Obtain Request
        RestRequest request = RestContext.request;
        
        String caseId = request.requestURI.substring(request.requestURI.lastIndexOf('/')+1);
        Case thisCase = [SELECT Id FROM Case WHERE Id =: caseId];
        delete thisCase;
    }
    
    //Method for Upsert data
    @HttpPut
    global static Id upsertCase(String subject, String status, String origin, String priority, String id){
        Case thisCase = new Case(Id = id,
            					Subject = subject,
                                Status = status,
                                Origin = origin,
                                Priority = priority
                                );
        upsert thisCase;
        return thisCase.Id;
    }
    
    //Method for Update Data
    @HttpPatch
    global static Id updateCaseFields(){
        
        //Create and Obtain an Object Request
        RestRequest request = RestContext.request;
        
        //GET Id from request by requestURI.substring()
        String caseId = request.requestURI.substring(request.requestURI.lastIndexOf('/')+1);
        
        Case thisCase = [SELECT Id FROM Case WHERE Id =: caseId];
        
        //Deserialize JSON into Map(Name, value)
        Map<String, Object> params = (Map<String, Object>)JSON.deserializeUntyped(request.requestBody.toString());
        
        //Iterate through each value in the Map
        for(String fieldName : params.keySet()){
            //Set the field and value on the Case sObject
            thisCase.put(fieldName, params.get(fieldName));
        }
        
        update thisCase;
        return thisCase.Id;
    }
    
}