@isTest
global class AnimalLocatorMock implements HttpCalloutMock{

    //Implement Inteface Method HttpCallout
    global HttpResponse respond(HTTPRequest req){
        //Create a fake Response
        HttpResponse response = new HttpResponse();
        response.setHeader('Content-Type', 'application/json');
        response.setStatusCode(200);
        response.setBody('{"animal":{"id":1,"name":"chicken","eats":"chicken food","says":"cluck cluck"}}');
        
        return response;
    }
    
}