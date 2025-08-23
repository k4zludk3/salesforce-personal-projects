public class DeleteRecord {

    public static void RecordDelete() {
        
        //Criar uma variável para receber uma Query
        Account[] queriedAccount = [SELECT Id FROM Account WHERE Name = 'SFDC Account'];
        //Comando Delete para excluir o registro
        delete queriedAccount;
        
    }
    
}