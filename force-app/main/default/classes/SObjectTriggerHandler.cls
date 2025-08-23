public abstract class SObjectTriggerHandler {

    private static Boolean runTrigger = true;
    
    public static void enableTrigger(){
        runTrigger = true;
    }
    
    public static void disableTrigger(){
        runTrigger = false;
    }
    
    public static Boolean isEnabled(){
        return runTrigger;
    }
    
    public void run(){
        if(isEnabled()){
            switch on Trigger.OperationType{
                when BEFORE_INSERT{
                    
                }
                when BEFORE_UPDATE{
                    
                }
                when BEFORE_DELETE{
                    
                }
                when AFTER_INSERT{
                    
                }
                when AFTER_UPDATE{
                    
                }
                when AFTER_DELETE{
                    
                }
                when AFTER_UNDELETE{
                    
                }
            }
        }
    }
    
    protected virtual void beforeInsert(){
        
    }
    
    protected virtual void beforeUpdate(){
        
    }
    
    protected virtual void beforeDelete(){
        
    }
    
    protected virtual void afterInsert(){
        
    }
    
    protected virtual void afterUpdate(){
        
    }
    
    protected virtual void afterDelete(){
        
    }
    
    protected virtual void afterUndelete(){
        
    }
}