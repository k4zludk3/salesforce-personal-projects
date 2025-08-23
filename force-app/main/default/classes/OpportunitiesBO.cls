public class OpportunitiesBO {
	
   private static List<Vers_es_da_Oportunidade__c> lstVersaoOppt = new List<Vers_es_da_Oportunidade__c>();
   private static Vers_es_da_Oportunidade__c versaoOppt = new Vers_es_da_Oportunidade__c();        
   private static Map<Id,Opportunity> mapOldOppt; 
   private static List<Vers_es_da_Oportunidade__c> lstVersoesAnterioresOppt;
    
    private static final OpportunitiesBO instance = new OpportunitiesBO();
    
    public OpportunitiesBO getInstance(){
        return instance;
    }
    
    public static void verificaFaixaDesconto(List<Opportunity> lstOpptNew){
        for(Opportunity opptNew : lstOpptNew){     
            if(opptNew.Discount_Percet__c < 0.5){
                opptNew.Discount_Percent_Status__c = 'Approved';
            }
        }
    }
    
    public static void versionaOportunidadesNovas(List<Opportunity> lstDadosAtuais){
        
        List<Vers_es_da_Oportunidade__c> lstVersoesInsert = new List<Vers_es_da_Oportunidade__c>();
        
        for(Opportunity opptAtual : lstDadosAtuais){
           versaoOppt.Name = opptAtual.Name + ' Versão 1';
           versaoOppt.Oportunidade_Original__c = opptAtual.id;
           versaoOppt.ltima_vers_o__c = true;
           versaoOppt.Numero_da_Versao__c = 1;
           lstVersoesInsert.add(versaoOppt);
        }
        
        insert lstVersoesInsert;
    }
    
    //Método que cria versões das oportunidades existentes, acionado por trigger quando houver update.
    public static void versionaOportunidadesExistentes(List<Opportunity>lstOpptAtual, List<Opportunity>lstOpptAnterior){
        //Registro old
        mapOldOppt = new Map<Id,Opportunity>(lstOpptAnterior);
                
        for( Opportunity opptAtual : lstOpptAtual ){
                          
            Opportunity opptOld = mapOldOppt.get(opptAtual.id); 
                
            //Selecionar as Versões das Oportunidades Anteriores
            lstVersoesAnterioresOppt  = [SELECT Name,ltima_vers_o__c 
                               FROM Vers_es_da_Oportunidade__c 
                               WHERE Oportunidade_Original__c =: opptAtual.Id];
            
            //Remover checkbox selecionado das versões anteriores
            for(Vers_es_da_Oportunidade__c versoesAnteriores : lstVersoesAnterioresOppt){     
                if(versoesAnteriores.ltima_vers_o__c == true){
                   versoesAnteriores.ltima_vers_o__c = false; 
                }                     
            }
            //Atualizar registros anteriores
            update lstVersoesAnterioresOppt;
            
            //Criar Registro de Versão da Oportunidade
            versaoOppt.Oportunidade_Original__c = opptAtual.Id;
            versaoOppt.ltima_vers_o__c = true;
            versaoOppt.Numero_da_Versao__c = lstVersoesAnterioresOppt.size() + 1 ;
            
            //### CONDIÇÕES FASE REPROVADA ###//
            if(opptAtual.Situacao_da_Oportunidade__c == 'Reprovada'){
                versaoOppt.Name = opptOld.Name + ' Versao ' + (lstVersoesAnterioresOppt.size() + 1);
            }
            
            //### CONDIÇÕES FASE APROVADA ###//
            if(opptAtual.Situacao_da_Oportunidade__c == 'Aprovada'){
              versaoOppt.Name = opptOld.Name + ' Versão ' + (lstVersoesAnterioresOppt.size() + 1);   
            }
            
			lstVersaoOppt.add(versaoOppt); 
            
            //DML Insert
            insert lstVersaoOppt;
         }

    }
    
}
            //sObject sObj = Database.query(SOQL_LIMIT_1);
            //List<sObject> lstSobj = Database.query(SOQL);