public class BatchApexErrorTriggerHandler extends SObjectTriggerHandler{
    
    public List<BatchApexErrorEvent> records {get; private set;}
    public Map<Id, BatchApexErrorEvent> oldRecords {get; private set;}
    
    public BatchApexErrorTriggerHandler(){
        this.records = (List<BatchApexErrorEvent>) Trigger.new;
        this.oldRecords = (Map<Id, BatchApexErrorEvent>) Trigger.oldMap;
    }
    
    protected override 
        void afterInsert(){
            BatchApexErrorHandler.getInstance().insertBatchLeadConvertErrors(this.records);
        }
    
}