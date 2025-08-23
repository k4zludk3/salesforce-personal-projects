public class ExecutaTriggerOpportAfterInsert implements TriggerExecucao{

    private static final ExecutaTriggerOpportAfterInsert instance = new ExecutaTriggerOpportAfterInsert();
    
    public static ExecutaTriggerOpportAfterInsert getInstance(){
        return instance;
    }
    
    public void executar(List<sObject>lstDadosAtuais, List<sObject>lstDadosAnteriores, Map<Id,sObject>mapDadosAtuais, Map<Id,sObject>mapDadosAnteriores){
        
        OpportunitiesBO.versionaOportunidadesNovas(lstDadosAtuais);
        
    }
}