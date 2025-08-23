public class DownloadOpportunitiesController {

    public List<Account> accounts {get; set;}
    public static Boolean isExport {get; set;}
    
    public DownloadOpportunitiesController(){
        accounts = [SELECT Name, Owner.Name FROM Account LIMIT 20];
        isExport = false;
    }
    
    public void getExport(){
        isExport = true;
    }

}