public with sharing class AjaxWildCardController {

    public String inputtext {get; set;}
    public List<Account> acctList {get; set;}
    public boolean flagshow {get; set;}
    
    public AjaxWildCardController(){
        flagshow = false;
    }
    
    public void actionSupMethod(){
        
        acctList = database.query('select name,accountnumber from account where name like '+'\''+'%'+inputtext+'%'+'\'');
    }
    
}