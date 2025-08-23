public class RandomContactFactory {

    public static List<Contact> generateRandomContacts(integer numAccts, String lastName){
        
        //Create an object of type List for add a collection of values.
        List<Contact> contactList = new List<Contact>();
        
        //FOR to control a count of new contacts create in according with the values of variables numAccts of the parameter.
        FOR(Integer i=0; i<numAccts; i++) {
            //Create an object from Contact to insert values
            Contact contt = new Contact (FirstName = 'Test '+ i, LastName = lastName);
            contactList.add(contt); //add elements in the contactList
        }
        //Return of values add in the object contactList
        return contactList;
    }
    
}