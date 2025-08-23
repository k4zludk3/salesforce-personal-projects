public with sharing class SpeakerControllerExtension{

    private final Speaker__c speaker;
    private ApexPages.StandardController stdController;
    public blob picture { get; set; }
    public String errorMessage { get; set; }

    
    public SpeakerControllerExtension(ApexPages.StandardController stdControl){
        this.speaker = (Speaker__c) stdControl.getRecord();
        this.stdController = stdControl;
    } 
    
    
    public PageReference save() {
        
        errorMessage = '';
        
        try {
            if (picture != null) {
                
                Attachment attachment = new Attachment();
                attachment.body = picture;
                attachment.name = 'speaker_' + speaker.id + '.jpg';
                attachment.parentid = speaker.id;
                attachment.ContentType = 'application/jpg';
                insert attachment;
                
                speaker.Picture_Path__c = '/servlet/servlet.FileDownload?file=' + attachment.id;
            }
            else {
                speaker.Picture_Path__c = '';
            }
            
            upsert speaker;
            return new ApexPages.StandardController(speaker).view();
            
        } catch(System.Exception ex) {
            errorMessage = ex.getMessage();
            return null;
        }
    }

}