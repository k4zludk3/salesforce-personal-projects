public class IntegrationWorkbook {

    //Inner class to assign elements from external system.
    public class ExternalOrder{
        public String id {get; set;}
        public integer order_number {get; set;}
    }
    
   	//1) prepares JSON-formatted data to send to the remote service
  	//2) makes an HTTP call to send the prepared data to the remote service, and then    
    //3) processes any JSON-formatted data returned by the remote service to update the local Invoices with the corresponding external IDs in the remote system.
      
    //1)prepares JSON-formatted data to send to the remote service
    @future (callout = true) //indicates that this is an asynchronous call
    public static void postOrder(List<Id> invoiceIds){
        //Create a JSON generator Object
        JSONGenerator gen = JSON.createGenerator(true);
        //Open the JSON Generator
        gen.writeStartArray();
        // interate through the list of invoices passed in to the call writing each invoice ID to the array
        for (Id invoiceId : invoiceIds){
            gen.writeStartObject();
            gen.writeStringField('id', invoiceId);
            gen.writeEndObject();
        }
        //Close the JSON Generator
        gen.writeEndArray();
        //Create a String from the JSON generator
        String jsonOrders = gen.getAsString();
        System.debug('jsonOrders: ' + jsonOrders );
        
        //2)makes an HTTP call to send the prepared data to the remote service
        // create an HTTPrequest object
        HttpRequest req = new HttpRequest();
        // set up the HTTP request with a method, endpoint, header, and body
        req.setMethod('Post');
        req.setEndpoint('https://{appname}.herokuapp.com/order');
        req.setHeader('Content-Type', 'application/json');
		req.setBody(jsonOrders);
        //Create a new HTTP Object
        Http http = new  Http();
        // create a new HTTP response for receiving the remote response then use it to send the configured HTTPRequest
        HttpResponse response = http.send(req);
        System.debug('Fulfillment service returned '+ response.getBody());
        
        //3) Processes any JSON-formatted data returned by the remote service to update the local Invoices with the corresponding external IDs in the remote system.
        // Examine the status code from the HTTPResponse. 
        // If status code != 200, write debugging information, done
        if(response.getStatusCode() != 200){
            System.debug('Error from ' + req.getEndpoint() + ' : ' + response.getStatusCode() + ' ' + response.getStatus());
        }
        // If status code = 200, update each Invoice with the external ID returned by the fulfillment service.
        else {
        // Retrieve all of the Invoice records originally passed into the method call to prep for update.
        List<Invoice__c> invoices = [SELECT Id FROM Invoice__c WHERE Id IN :invoiceIds];
        // Create a list of external orders by deserializing the JSON data returned by the fulfillment service.
        List<ExternalOrder> orders = (List<ExternalOrder>)JSON.deserialize(response.getBody(), List<ExternalOrder>.class);
        // Create a map of Invoice IDs from the retrieved invoices list.    
        Map<Id, Invoice__c> invoiceMap = new Map<Id,Invoice__c>(invoices);
        // Update the order numbers in the invoices
        for(ExternalOrder order : orders){
             Invoice__c invoice = invoiceMap.get(order.id);
             invoice.OrderId__c = String.valueOf(order.order_number);	
        }
        // Update all invoices in the database with a bulk update
        update invoices;    
    	}
    }
}