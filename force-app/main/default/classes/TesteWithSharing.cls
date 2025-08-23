public with sharing class TesteWithSharing {
	
    public List<Opportunity> listOppt {get; set;}
    
    public TesteWithSharing(){
    	listOppt = new List<Opportunity>([SELECT Id, Name FROM Opportunity WHERE Name LIKE 'Teste Visibilidade']);        
    }

}