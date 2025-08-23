public without sharing class BOExpurgo 
{
    private static final BOExpurgo instance = new BOExpurgo();
    private static Set<String> fieldsObjectExpurgo = new Set<String>();
    public static Boolean objetoPai = false;
    public static Boolean objetoFilho = false;
  
    private BOExpurgo(){}
    
    public static BOExpurgo getInstance()
    {
        return instance;
    }

    public String getQueryForExpurgo(Expurgo__mdt objeto)
    {
        String query = '';
        
        if(objeto != null)
        {   
			query = this.getFieldsSOQL(objeto.NomeAPI__c);
     		
            //SOQL objeto filho - subquery
            if(objeto.ExpurgarObjetoFilho__c)
            {
               query += + ',(' + this.getFieldsSOQL(objeto.NomeAPIObjetoFilho__c) + ' FROM '+ objeto.NomeRelacionamento__c + ')';
            }
            
            query += ' FROM ' + objeto.NomeAPI__c;
        }
        else
        {
            throw new ExpurgoException('Ocorreu um erro. Referência a um objeto nullo. Classe BOExpurgo: método getQueryForExpurgo().');
        }
        
        //Quantidade de dias parametrizados até a data atual.
        String filtrosSOQL = this.getFiltroSOQL(objeto); 
    	
        System.debug('# query + filtro : ' + query + filtrosSOQL);
        return query + filtrosSOQL;
    }
           
    private static Set<String> getFieldsObject(String nomeObjeto)
    {
        if(nomeObjeto != null)
        {
            return SchemaDescribeSObject.getInstance().getAllFieldsObject(nomeObjeto);
        }
        else
        {
            throw new ExpurgoException('Ocorreu um erro. Referência a um objeto nullo. Classe BOExpurgo: método getFieldsObject().');
        }
    }
    
    private String getFieldsSOQL(String nomeObjeto)
    {
		String query = '';
        fieldsObjectExpurgo = getFieldsObject(nomeObjeto);
        List<String> fields = new List<String>();
        
        for(String field : fieldsObjectExpurgo)
        {
            fields.add(field);
        }
        
        for(integer i=0; i < fields.size(); i++)
        {
            if(i == 0)
            {
                query = 'SELECT ' + fields.get(i);
            }
            else
            {
                query += ',' + fields.get(i);
            }
        }
        
        return query;
    }
    
    private String getFiltroSOQL(Expurgo__mdt objetoExpurgo)
    {
        String filtro = ' WHERE LastModifiedDate < LAST_N_DAYS: ' + objetoExpurgo.PeriodoExpurgo__c;
        
        if(objetoExpurgo.DeveloperName == 'ExpurgoTarefasLigacao')
        {
            filtro += ' AND Subject LIKE : ligacao';
        }
        else if(objetoExpurgo.DeveloperName == 'ExpurgoTarefas')
        {
            filtro += ' AND Subject !=: ligacao';
        }
        else if(objetoExpurgo.DeveloperName == 'ExpurgoTarifasCarrinho')
        {
            String[] fases = new String[]{'Fechado e perdido', 'Venda confirmada'};
            filtro += ' AND Produtos_Alelo__r.Oportunidade__r.StageName IN : fases';
        }
        
        return filtro;
    }
    
    public List<Expurgo__mdt> getDataExpurgo()
    {
        return DAOExpurgo.getInstance().getData();
    }
    
    public void scheduleExpurgo()
    {
        List<Expurgo__mdt> dadosExpurgo = this.getDataExpurgo();
 		String CRON_EXP = ''; //pode existir agendamento para o mesmo horário ?       
        
        for(Expurgo__mdt dado : dadosExpurgo)
        {
            CRON_EXP = '* * ' + String.valueOf(dado.HorarioExecucao__c) + ' ? * SUN';
            BatchExpurgoAtento batch = new BatchExpurgoAtento(dado);
            ScheduleExpurgoAtento scheduleExpurgo = new ScheduleExpurgoAtento();
            System.schedule(dado.NomeProcesso__c, CRON_EXP, scheduleExpurgo);
        }
    }
    
    public String gerarCabecalhoArquivoCSV(String nomeObjetoExpurgo)
    {
        CSVExpurgo csv = new CSVExpurgo();
        String cabecalho;
        
        fieldsObjectExpurgo = getFieldsObject(nomeObjetoExpurgo);
        
        if(fieldsObjectExpurgo != null)
        {
            return cabecalho = csv.getCabecalhoCSV(fieldsObjectExpurgo);
        }
        else
        {
            throw new ExpurgoException('Ocorreu um erro. Referência a um objeto nullo. BOExpurgo: método gerarCabecalhoArquivoCSV().');
        }
        
    }
    
    public String gerarLinhaArquivoCSV(Object record, Expurgo__mdt objetoExpurgo)
    {
        CSVExpurgo csv = new CSVExpurgo();
        String linha; 
        
        fieldsObjectExpurgo = fieldsObjectExpurgo.isEmpty() ? this.getFieldsObjectExpurgo(objetoExpurgo) : fieldsObjectExpurgo;
        
        if(fieldsObjectExpurgo != null)
        {
            return linha = csv.getLinhaCSV(record, fieldsObjectExpurgo);
        }
        else
        {
            throw new ExpurgoException('Ocorreu um erro. Referência a um objeto nullo. BOExpurgo: método gerarCabecalhoArquivoCSV().');
        }
    }
    
    private Set<String> getFieldsObjectExpurgo(Expurgo__mdt objetoExpurgo)
    {
       Set<String> fields;
        
       if(objetoPai)
       {
           fields = getFieldsObject(objetoExpurgo.NomeAPI__c);
       }
       else if(objetoFilho)
       {
           fields = getFieldsObject(objetoExpurgo.NomeAPIObjetoFilho__c);
       }
        
       return fields;
    }
}