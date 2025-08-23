public class SessionSpeakerBO {

    public static void RejectDoubleBooking(List<Session_Speaker__c> newSessionSpeakers){
        
    /*   
        Map<Id, DateTime> mapSessionDateTime = new Map<Id,DateTime>();
         Set<Id> setIdSpeaker = new Set<Id>();
        
        for(Session_Speaker__c sspk : sspks){
            mapSessionDateTime.put(sspk.Session__c, sspk.Session__r.Session_Date__c);
            setIdSpeaker.add(sspk.Id);
        }
        
        List<Session_Speaker__c> listSpeakers = [SELECT Id, Speaker__c, Session__c,Session__r.Session_Date__c 
                                                 FROM Session_Speaker__c 
                                                 WHERE Speaker__c IN : setIdSpeaker];
        
        for(Session_Speaker__c related_speaker : sspks){
            DateTime dateSession = mapSessionDateTime.get(related_speaker.Session__c);
            for(Session_Speaker__c request_session_speaker : listSpeakers){
                if(related_speaker.Speaker__c == request_session_speaker.Speaker__c &&
                   related_speaker.Session__r.Session_Date__c == dateSession){
                       related_speaker.addError('O palestrante já está agendado para uma sessão nesse horário.');
                   }
            }
        }
        
    }*/
    
        
       
        Set<Id> setIdSpeaker = new Set<Id>();
        Map<Id, DateTime> mapRequestedBooking = new Map<Id, DateTime>();
        
        for(Session_Speaker__c sessionspk : newSessionSpeakers){
            //Collect set Id - Speaker requested booking
            setIdSpeaker.add(sessionspk.Speaker__r.Id);
            //Collect map - Key = Session Id
            mapRequestedBooking.put(sessionspk.Session__c, null);
        }
        
        //Get Session Related
        List<Session__c> sessionsRelatedRequest = [SELECT Id, Session_Date__c 
                                                   FROM Session__c 
                                                   WHERE Id IN : mapRequestedBooking.keySet()];
        
        for(Session__c session : sessionsRelatedRequest){
            //Collect map - Key = Id Session and Value = DateTime  
            mapRequestedBooking.put(session.Id, session.Session_Date__c);
        }
        
        List<Session_Speaker__c> RequestedBooking = [SELECT Id, 
                                                       Speaker__c,
                                                       Session__c,
                                                       Session__r.Session_Date__c 
                                                       FROM Session_Speaker__c WHERE Speaker__c IN : setIdSpeaker ];
       
        
        for(Session_Speaker__c requested_session_speaker : newSessionSpeakers){
            
            DateTime dateTimeRequestedSession = mapRequestedBooking.get(requested_session_speaker.Session__c);
            
            for(Session_Speaker__c related_speaker : RequestedBooking){
                if(related_speaker.Session__c == requested_session_speaker.Session__c &&
                   related_speaker.Session__r.Session_Date__c == dateTimeRequestedSession){
                    requested_session_speaker.addError('O orador já está agendado para uma sessão nesse horário.');
                }
                
            }
        }
    }
    
    public static void SendConfirmationEmail(){
        
    }
    
}