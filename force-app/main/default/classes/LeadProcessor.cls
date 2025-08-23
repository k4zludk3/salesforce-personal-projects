global class LeadProcessor implements Database.Batchable<sObject>{

    global String query= 'SELECT Id, LeadSource FROM Lead';
    
    //start() - coletar os registros para escopo do contexto de execução
    global Database.QueryLocator start(Database.BatchableContext bc){
        return Database.getQueryLocator(query);
    }
    
    //execute() - executar processos com os registros do escopo   
    global void execute(Database.BatchableContext bc, List<Lead> scope){
        List<Lead> leadsToUpdate = new List<Lead>();
        for(Lead le : scope){
            le.LeadSource = 'Dreamforce';
            leadsToUpdate.add(le);
        }
        update leadsToUpdate;
    }
    
    //finish() - ação após término do trabalho batch
    global void finish(Database.BatchableContext bc){
        
    }
}