//Esta classe de exemplo contém o "future method" que executa o callout.
public class CalloutClassExample {
	
    //callout: representa a chamada de uma classe Apex para um serviço externo da Web.
    
    //Método da chamada (Method of callout).
    @future(callout=true)
    public static void makeCallout() {
        HttpRequest request = new HttpRequest();
        //Set the endpoint URL.
        String endpoint = 'http://YourHost/YourService';
        request.setEndpoint(endpoint);
        //Set the HTTP verb to GET.
        request.setMethod('GET');
        //Send the HTTP request and get the response
        HttpResponse response = new HTTP().send(request);
               
    }
//the trigger that calls the method in the class to make a callout asynchronously.
 /*   trigger  CalloutTrigger ON Account (before insert, before update) {
        CalloutClass.makeCallout();
    } */  
    
}