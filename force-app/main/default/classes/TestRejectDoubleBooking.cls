@isTest
private class TestRejectDoubleBooking{

 @isTest
 static void TestSingleBooking(){
    DateTime now = System.now();
    
    Speaker__c speaker = new Speaker__c(First_Name__c='John', Last_Name__c='Smith');
    insert speaker;

    Session__c session = new Session__c(Name='Some Session', Session_Date__c=now);
    insert session;
    
    Session_Speaker__c assignment = new Session_Speaker__c(Session__c=session.Id, Speaker__c=speaker.Id);
    
    Database.SaveResult sr = Database.insert(assignment, false);
    
    System.assert(sr.isSuccess());
 }
 
 @isTest
 static void TestDoubleBooking(){
     DateTime now = System.now();
     
     Speaker__c speaker = new Speaker__c(First_Name__c='John', Last_Name__c='Smith');
    insert speaker;

    Session__c session1 = new Session__c(Name='Some Session1', Session_Date__c=now);
    insert session1;
    
    Session__c session2 = new Session__c(Name='Some Session2', Session_Date__c=now);
    insert session2;
    
    Session_Speaker__c assignment1 = new Session_Speaker__c(Session__c=session1.Id, Speaker__c=speaker.Id);
    insert assignment1;
    
    Session_Speaker__c assignment2 = new Session_Speaker__c(Session__c=session2.Id, Speaker__c=speaker.Id);
    
    Database.SaveResult sr = Database.insert(assignment2, false); //AllOrNone = false (permite sucesso parcial da operação)
    
    System.assert(!sr.isSuccess());
    
 }
 
}