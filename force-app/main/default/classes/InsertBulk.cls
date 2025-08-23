public class InsertBulk {

    public static void InsertBulkContacts() {
        List<Contact> conList = new List<Contact> {
       new Contact (FirstName = 'Joe', LastName='Smith', Department='Finance'),
       new Contact(FirstName='Kathy',LastName='Smith',Department='Technology'),
       new Contact(FirstName='Caroline',LastName='Roth',Department='Finance'),
       new Contact(FirstName='Kim',LastName='Shain',Department='Education')};
		
       //Bulk insert all contacts with one DML call
       insert conList;
           
        //List to hold the new contacts to update
        //Create an sObject List
        List <Contact> listToUpdate = new List <Contact>();
        
        //Iterate trough the list and add a title only
        //If th department is Finance
        for (Contact con : conList) {
            if (con.Department == 'Finance') {
                con.Title = 'Financial Analyst';
                //Add updated contact sObject to the list.
                listToUpdate.add(con);
            } 
        }
    //Bulk update all contacts with one DML call
    update listToUpdate;
        
        }

    }