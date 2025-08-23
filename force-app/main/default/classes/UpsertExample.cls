public class UpsertExample {
    
    //Method of Class - to upsert Contact
    public static void upsertContact(){
   
//Create the Contact sObject        
Contact jane = new Contact (FirstName='Jane',
                         LastName='Smith',
                         Email='jane.smith@example.com',
                         Description='Contact of the day');
        
//Insert the contact by using DML        
insert jane;

//Create second Contact sObject
//This variable doesn't have any ID set.        
Contact jane2 = new Contact  (FirstName='Jane',
                         LastName='Smith',
                         Email='jane.smith@example.com',
                         Description='Prefers to be contacted by Email.');
                              
//Upsert the contact by using the idLookup field for matching
upsert jane2 Contact.field.Email;

//Verify that the contact has been updated
System.assertEquals('Prefers to be contacted by Email.', [SELECT Description FROM Contact WHERE Id=:jane.Id].Description);
    }
    
    //Other Example for use Operation DML Upsert
    public static void twoContactsUpsert(){
        
    Contact josh = new Contact(FirstName='Josh',LastName='Kaplan',Department='Finance');      
    //Insert the contact by using operation DML Insert
    insert josh;

     //Josh's record has been inserted
     //so the variable josh has now an ID
     //wich will be used to match the records by upsert
     josh.Description = 'Josh\'s record has been updated by the upsert operation';
        
     //Create the Kathu contact, but don't perform operation DML Insert
    Contact kathy = new Contact(FirstName='Kathy',LastName='Brown',Department='Technology');

	//List to hold the new contacts to upsert
        List<Contact> contacts = new List <Contact> {josh, kathy};
    //Call upsert
    upsert contacts; 
        
        //Result: Josh is updated and Kathy is created.
    }
}