public class JobApplicationBO{

    JobApplicationBO instance = new JobApplicationBO();
        
    public JobApplicationBO getInstance(){
        return instance;
    }
       
    public static void verificaReviews(List<Review__c> lstDadosAtuaisReview){
                
        Set<Id> setIdsJobs = new Set<Id>();
        
        //Para cada Registro de Review da Lista
        for(Review__c revs : lstDadosAtuaisReview){
                 
            setIdsJobs.add(revs.Job_Application__c);
			System.debug('revs.Job_Application__c >>> ' +revs.Job_Application__c);
                 
        }
        
        for(Job_Application__c jobsStatus : [SELECT Status__c FROM Job_Application__c WHERE Id =: setIdsJobs]){
            
			Job_Application__c jobsApp = new Job_Application__c();
            System.debug('jobsStatus >>> ' +jobsStatus);
            
            if(jobsStatus.Status__c == 'Contratado'){ 
               trigger.New[0].addError('Não é possível criar um comentário para um candidato que já está contratado.');     
            }
            
            if(jobsStatus.Status__c == 'Rejeitado'){               
                trigger.New[0].addError('Não é possível criar um comentário para um candidato que foi rejeitado.');
            }
        }
        
    }
}