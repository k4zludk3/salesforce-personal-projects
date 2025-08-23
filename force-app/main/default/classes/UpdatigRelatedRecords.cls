public class UpdatigRelatedRecords {

    public static void UpdateRecordsRelated() {
        
        //Consulta para o objeto Contato, que está associada com o objeto Account
        //Criar uma instância da Classe Contact (querieContact)
        Contact querieContact = [SELECT Account.Name FROM Contact WHERE FirstName = 'Mario' AND LastName = 'Ruiz' LIMIT 1];
        
        //Atualizar o Número do Telefone deste Contato
        querieContact.Phone = '450.255.1212';
        
        //Atualizar a Industria da Conta relacionada
        querieContact.Account.Industry = 'Technology';
        
        //Duas operações DML separadas
        //DML para atualizar o telefone do Contato
        update querieContact;
        //DML para atualizar a Industria da Conta relacionada
        update querieContact.Account;
    }
    
}