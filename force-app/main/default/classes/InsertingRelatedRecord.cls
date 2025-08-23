public class InsertingRelatedRecord {

    public static void InsertingRecordRelated () {
        //Criar um objeto da Classe Account e passar valores por parâmetro.
        Account acct = new Account (Name = 'SFDC Account');
        //Operação DML insert - Enviar os valores passados por parâmetro no objeto acct
        insert acct;
        
        //Após inserir o valor ele se torna um registro na plataforma.
        //Este registro adquire um ID
        //Acessa o ID deste registro
        ID acctID = acct.ID;
        
        //Adicionar um contato para esta conta que foi criada.
        Contact mario = new Contact (FirstName = 'Mario', LastName = 'Ruiz', Phone = '415.555.2222', AccountId = acctID);
        insert mario;
    }
    
}