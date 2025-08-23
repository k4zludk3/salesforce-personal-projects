public class OlderAccountsUtility {
    
    public static void updateOlderAccounts() {
 //Obter as 5 contas mais antigas
 //O código primeiro ordena contas pela data em que eles foram criados. 
 //Ele então pega os cinco registros mais antigos.
 Account[] oldAccounts = [Select Id, Description FROM Account Order By CreatedDate ASC LIMIT 5];
	
 //Faz um Loop Através das 5 contas obtidas e Atualiza o campo Descrição
    for (Account acct : oldAccounts) {
        acct.Description = 'Heritage Account';
    }    
    
 //Salvar as Alterações feitas   
 update oldAccounts;
}
}