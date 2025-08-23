public class NewCaseListController {
    
    public List<Case> getNewCases(){
        List<Case> lstCases = [SELECT Id, CaseNumber FROM Case WHERE Status = 'New'];
        return lstCases;
    }
    
}