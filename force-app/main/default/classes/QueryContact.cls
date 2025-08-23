public class QueryContact {
    public static Id getContactID(String lastName, String title) {
        try {
            Contact myContact = Database.query(
                'SELECT ID FROM Contact WHERE lastName = :lastName AND title = :title LIMIT 1'
            );
            return myContact.Id;
        } catch (Exception ex) {
            return null;
        }
    }
    
    public static Id getContactIDWithBinds(Map<String, Object> bindVars) {
		String queryStr = 'SELECT Id FROM Contact WHERE LastName = :lastName AND Title = :title LIMIT 1';

		Contact ctt = Database.queryWithBinds(
                        queryStr, 
                        bindVars, 
                        AccessLevel.USER_MODE
                    );
        
        return ctt.Id;
    }
}