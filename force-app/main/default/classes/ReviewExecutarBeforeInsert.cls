public class ReviewExecutarBeforeInsert implements TriggerExecucao {

  	public void executar(List<sObject>lstDadosAtuais, List<sObject>lstDadosAnteriores, Map<Id, sObject> mapDadosAtuais, Map<Id, sObject>mapDadosAnteriores)
    {
        JobApplicationBO.verificaReviews(lstDadosAtuais);
    }
    
}