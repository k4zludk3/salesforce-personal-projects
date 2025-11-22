public with sharing class SalesforceHackerRank {
    // Return map: AccountId -> #Contacts that have LastActivityDate in the last N days
    public static Map<Id, Integer> countRecentContacts(Set<Id> accountIds, Integer days) {
        Map<Id, Integer> recentContactsLastActivity = new Map<Id, Integer>();
        if(!accountsIds.isEmpty() && days != null && days > 0) {
            Date cutoffDate = Date.today().addDays(-days);
            for(Account acc : [SELECT Id, 
                                          (SELECT Id 
                                           FROM Contacts 
                                           WHERE LastActivityDate >= :cutoffDate) 
                                          FROM Account 
                                          WHERE Id IN :accountIds]) {
                recentContactsLastActivity.put(acc.Id, acc.Contacts.size());
            }

            /*Date cutoffDate = Date.today().addDays(-days);
            AggregateResult[] results = [
                SELECT AccountId, COUNT(Id) cnt
                FROM Contact
                WHERE AccountId IN :accountIds AND LastActivityDate >= :cutoffDate
                GROUP BY AccountId
            ];

            for (AggregateResult ar : results) {
                Id accountId = (Id) ar.get('AccountId');
                Integer count = (Integer) ar.get('cnt');
                recentContactsLastActivity.put(accountId, count);
            }*/
        }

        return recentContactsLastActivity;
    }

    // Email normalization: lower-case + trim spaces; ignore records with null/empty email
    // Non-null Company, highest LeadScore wins and Newest LastModifiedDate wins
    public static Map<String, LeadMergeDTO> leadMergeByEmail(List<Lead> leads) {
        Map<String, LeadMergeDTO> emailToLeadMergeMap = new Map<String, LeadMergeDTO>();
        Map<Id, Lead> leadsMap = new Map<Id, Lead>(leads);
        
        for(Lead ld : leads) {
            if(String.isBlank(ld.Email) || String.isBlank(ld.Company)) {
                continue;
            }

            String normalizedEmail = ld.Email.trim().toLowerCase();
            if(!emailToLeadMergeMap.containsKey(normalizedEmail)) {
                LeadMergeDTO dto = new LeadMergeDTO();
                dto.survivorId = ld.Id;
                emailToLeadMergeMap.put(normalizedEmail, dto);
            } else {
                LeadMergeDTO dto = emailToLeadMergeMap.get(normalizedEmail);
                Lead survivorLead = leadsMap.get(dto.survivorId);

                if(ld.LeadScore > survivorLead.LeadScore ||
                   (ld.LeadScore == survivorLead.LeadScore && ld.LastModifiedDate > survivorLead.LastModifiedDate)) {
                    dto.toMergeIds.add(dto.survivorId);
                    dto.survivorId = ld.Id;
                } else {
                    dto.toMergeIds.add(ld.Id);
                }
            }
        }

        return emailToLeadMergeMap;
    }

    class LeadMergeDTO {
        public Id survivorId;
        public Set<Id> toMergeIds = new Set<Id>();
    }
}