public class MyContactListController {

    //This Annotation enables client and server-side acess to the controller method
    @AuraEnabled
    public static List<Contact> getContacts(){
        return[SELECT Id, Name, Email, Title, Phone FROM Contact];
    }
}