/**
 * Interface que especifica um método para execuções de ações disparadas por triggers.
 * Cada objeto deve ter apenas uma Trigger, e para cada evento deverá ser criada uma classe
 * que implemente essa interface
	
*/
public interface TriggerExecucao {

    void executar(List<sObject>lstDadosAtuais, List<sObject>lstDadosAnteriores, Map<Id,sObject>mapDadosAtuais, Map<Id,sObject>mapDadosAnteriores);
    
}