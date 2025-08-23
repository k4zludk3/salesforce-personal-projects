public class ArquivoUtil 
{

    private static final String NOME_PASTA_PADRAO = 'ArquivosExpurgo';
    
    private ArquivoUtil()
    {
    }
    
    public static Id criarArquivoCSV(String nomeArquivo, StringBuilder conteudoArquivo)
    {
        Document arquivo = new Document();
        arquivo.Name = nomeArquivo + DateTime.now().format('_YYYYMMdd_HHmmss');
        arquivo.DeveloperName = arquivo.Name; 
        arquivo.Body = Blob.valueOf(conteudoArquivo.getStringPorLinha());
        system.debug('arquivo.Body: ' +arquivo.Body);
        arquivo.FolderId = getIdPastaPadrao();
        arquivo.ContentType = 'text/csv;charset=utf-8';
        arquivo.Type = 'csv';       
        arquivo.IsPublic = false;      
        Database.insert(arquivo);
        
        return arquivo.Id;
    }
    
    private static Id getIdPastaPadrao()
    {
        Folder pastaPadrao = [SELECT Id from Folder WHERE DeveloperName =: NOME_PASTA_PADRAO];
        return pastaPadrao.Id;
    }
}