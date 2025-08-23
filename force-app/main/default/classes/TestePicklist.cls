public class TestePicklist 
{
    public string selectedSLA {get; set;}
    
    public List<SelectOption> getPicklistValues()
    {
        Schema.DescribeFieldResult describeFieldSLA = Account.SLA__c.getDescribe();
        List<Schema.PicklistEntry> optionsFieldSLA = describeFieldSLA.getPicklistValues();
        List<SelectOption> options = new List<SelectOption>();
        
        for(Schema.PicklistEntry option : optionsFieldSLA)
        {
            options.add(new SelectOption(option.getLabel(), option.getValue()));
        }
        
        return options;
    }
}