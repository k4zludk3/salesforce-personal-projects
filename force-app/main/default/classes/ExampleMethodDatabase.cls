public class ExampleMethodDatabase {

    public static void methodDataBase() 
    {
        //Criar uma variável do tipo lista para guardar valores para o Objeto Contact
        List<Contact> conList = new List<Contact> {
       new Contact (FirstName = 'Joe', LastName='Smith', Department='Finance'),
       new Contact(FirstName='Kathy',LastName='Smith',Department='Technology'),
       new Contact(FirstName='Caroline',LastName='Roth',Department='Finance'),
       new Contact(FirstName='Kim',LastName='Shain',Department='Education')};
               
        //Inserir os valores da variável conList com uma operação DML
        Database.SaveResult[] srList = Database.Insert (conList, false);
        
        //Lógica para Percorrer por cada Resultado Retornado
        for (Database.SaveResult sr : srList) {
         if (sr.isSuccess()) {
            //Se a operação tiver êxito, identificar o ID destes registros com êxito.
             System.debug('O contato foi adicionado com sucesso. Contato ID: ' + sr.getId());
         } else {
             //Se a operação houver falha, identificar todos os erros
             for(Database.Error err : sr.getErrors()) {
                 System.debug ('Occoreu os seguintes errors.');
                 System.debug (err.getStatusCode() + ': ' + err.getMessage());
                 System.debug ('Os campos do contato que geraram este error:' + err.getFields());
             }
         }
            
        }
        
    }
    
}