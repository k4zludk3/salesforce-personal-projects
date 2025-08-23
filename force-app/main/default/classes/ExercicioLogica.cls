public class ExercicioLogica {

    public static void testeUmLogica(List<Session_Speaker__c> sspks){
        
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
        
    }
    
}