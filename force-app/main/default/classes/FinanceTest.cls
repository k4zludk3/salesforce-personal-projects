public class FinanceTest {

    public Map<Id, Job_Application__c> mapJobs; 
    public List<Job_Application__c> listJobs {get; set;}
    public List<Candidato__c> listCandidatosJobs {get; set;}
    public integer totalJobs {get; set;}
    
    public FinanceTest(){
        
        listJobs = [SELECT Id, Candidato__c, Position__c, Total_Rating__c, 
                   Number_of_Reviews__c, Average_Rating__c, Status__c FROM Job_Application__c];
        
        listCandidatosJobs = [SELECT Id, Phone__c, Mail__c, First_Name__c, 
                              Last_Name__c, US_Citizen__c, CreatedDate FROM Candidato__c 
                              WHERE Id IN (SELECT Candidato__c FROM Job_Application__c)];
        
        totalJobs = listJobs.size();
        
    }
    
    public void sortOrderPosition(){
        listJobs = [SELECT Id, Candidato__c, Position__c, Total_Rating__c, 
                   Number_of_Reviews__c, Average_Rating__c, Status__c FROM Job_Application__c ORDER BY Position__c];
    }
}