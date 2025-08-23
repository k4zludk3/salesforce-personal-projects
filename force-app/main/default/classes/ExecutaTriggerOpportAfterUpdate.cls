public class ExecutaTriggerOpportAfterUpdate implements TriggerExecucao{

    private static final ExecutaTriggerOpportAfterUpdate instance = new ExecutaTriggerOpportAfterUpdate();
    private static final String situacaoAndamento = 'Em andamento';
    
    public static ExecutaTriggerOpportAfterUpdate getInstance(){
        return instance;
    }
    
    public void executar(List<sObject>lstDadosAtuais, List<sObject>lstDadosAnteriores, Map<Id,sObject>mapDadosAtuais, Map<Id,sObject>mapDadosAnteriores){
        
        List<Opportunity> lstOpptNew = new List<Opportunity>();
        lstOpptNew = lstDadosAtuais;      
        
        for(Opportunity opptNew : lstOpptNew){
            if(opptNew.Situacao_da_Oportunidade__c != situacaoAndamento){
            	OpportunitiesBO.versionaOportunidadesExistentes(lstDadosAtuais, lstDadosAnteriores);
            }    
        }    
    } 
}