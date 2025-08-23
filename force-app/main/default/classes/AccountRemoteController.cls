global class AccountRemoteController {

    public String accountName {get; set;}
    public static List<Account> accts {get; set;}
    
    @RemoteAction
    global static List<Account> getAccount(String name){
        name = name.replaceAll('[*]', '%');
        accts = [SELECT Id, Name, Phone FROM Account WHERE Name =: name];
        return accts;
    }
    
}