public class BatchApexErrorHandler{
    private static final BatchApexErrorHandler instance = new BatchApexErrorHandler();
    
    private BatchApexErrorHandler(){
        
    }
    
    public static BatchApexErrorHandler getInstance(){
        return instance;
    }
    
    public void insertBatchLeadConvertErrors(List<BatchApexErrorEvent> records){
        List<BatchLeadConvertErrors__c> newRecordErrors = new List<BatchLeadConvertErrors__c>();
        System.debug('# records : ' + records);
        for(BatchApexErrorEvent error : records){
            BatchLeadConvertErrors__c batchLeadConvertError = new BatchLeadConvertErrors__c();
            batchLeadConvertError.AsyncApexJobId__c = error.AsyncApexJobId;
            batchLeadConvertError.Records__c = error.JobScope;
            batchLeadConvertError.StackTrace__c = error.StackTrace;
            newRecordErrors.add(batchLeadConvertError);
        }
        
        if(!newRecordErrors.isEmpty()){
            Database.insert(newRecordErrors);
        }
    }
}