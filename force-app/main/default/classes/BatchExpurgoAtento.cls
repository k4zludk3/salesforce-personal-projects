global without sharing class BatchExpurgoAtento implements Database.Batchable<sObject>
{
    private Expurgo__mdt objetoExpurgo;
    private StringBuilder conteudoArquivo;
    private StringBuilder conteudoArquivoObjetoFilho;
    //Atributos usado na query dinâmica
    private final String ligacao = '%Ligação%';
    private final String[] fases = new String[]{'Fechado e perdido', 'Venda confirmada'};
        
    
    public BatchExpurgoAtento(Expurgo__mdt objeto)
    {
        this.objetoExpurgo = objeto;
        this.conteudoArquivo = new StringBuilder();
        this.conteudoArquivoObjetoFilho = new StringBuilder();
    }

    global Database.QueryLocator start(Database.BatchableContext bc)
    {
        String query = BOExpurgo.getInstance().getQueryForExpurgo(this.objetoExpurgo);
        return Database.getQueryLocator(query);
    }
    
    global void execute(Database.BatchableContext bc, List<sObject> records)
    {	
        //Bloco para formar a string csv dos registros.
        BOExpurgo.objetoPai = true;
        for(Object record : records)
        {
            if(this.conteudoArquivo.isVazio())
            {
                this.conteudoArquivo.adicionar(BOExpurgo.getInstance().gerarCabecalhoArquivoCSV(this.objetoExpurgo.NomeAPI__c));
            }

			this.conteudoArquivo.adicionar(BOExpurgo.getInstance().gerarLinhaArquivoCSV(record, this.objetoExpurgo));            
        }
     
     	//Criar o arquivo csv do objeto pai.
        if(!this.conteudoArquivo.isVazio())
        {
        	ArquivoUtil.criarArquivoCSV(objetoExpurgo.NomeArquivoCSV__c, this.conteudoArquivo);
        }
        
        //Bloco para formar a string csv dos registros do objeto filho.
        if(this.objetoExpurgo.ExpurgarObjetoFilho__c)
        {
            BOExpurgo.objetoPai = false;
        	BOExpurgo.objetoFilho = true;
            List<SObject> recordChilds = new List<SObject>();
            
            for(SObject record : records)
            {   
                recordChilds = record.getSObjects(this.objetoExpurgo.NomeRelacionamento__c);
                System.debug('# recordChilds : ' + recordChilds);
                
                if(!recordChilds.isEmpty())
            	{
                    for(SObject recordChild : recordChilds)
                    {
                        if(this.conteudoArquivoObjetoFilho.isVazio())
                        {
                            this.conteudoArquivoObjetoFilho.adicionar(BOExpurgo.getInstance().gerarCabecalhoArquivoCSV(this.objetoExpurgo.NomeAPIObjetoFilho__c));
                        }
                        
                        this.conteudoArquivoObjetoFilho.adicionar(BOExpurgo.getInstance().gerarLinhaArquivoCSV(recordChild, this.objetoExpurgo));
                    }
            	}
            }
            
            //Criar o arquivo csv do objeto filho.
            if(!this.conteudoArquivoObjetoFilho.isVazio())
            {
                ArquivoUtil.criarArquivoCSV(objetoExpurgo.NomeArquivoCSVFilho__c, this.conteudoArquivoObjetoFilho);
            }
            
            //Deletar os registros filhos do contexto.
            delete recordChilds;
            Database.emptyRecycleBin(recordChilds);
        }
        
        //Deletar os registros pai do contexto. 
        delete records;
        Database.emptyRecycleBin(records);
    }
    
    global void finish(Database.BatchableContext bc)
    {
        System.debug('# this.conteudoArquivo > ' + this.conteudoArquivo);
    }
}