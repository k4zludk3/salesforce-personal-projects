public class CustomControl {

    public Account acct {get; private set;}
    
    //Method Constructor
    public CustomControl()
    {
        Id id = ApexPages.currentPage().getParameters().get('id');
        acct = (id == null) ? new Account() : [SELECT Name, Phone, Industry FROM Account WHERE Id =: id];
    }
    
    public PageReference save()
    {
        try 
        {
         upsert(acct);   
        } 
        catch (System.DmlException e) 
        {
            ApexPages.addMessages(e);
            return null;
        }   
        
        //Se o método save() for executado com sucesso
        PageReference redirectSucess = new ApexPages.StandardController(acct).view();
        return redirectSucess;
    }
}