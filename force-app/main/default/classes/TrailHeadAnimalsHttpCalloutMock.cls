@isTest
global class TrailHeadAnimalsHttpCalloutMock implements HttpCalloutMock{
	//Implement Inteface Methods HttpCalloutMock
    global HTTPResponse respond(HTTPRequest req){
        //Create a fake response
        HTTPResponse response = new HTTPResponse();
        response.setHeader('Content-Type', 'application/json');
        response.setBody('{"animals": ["majestic badger", "fluffy bunny", "scary bear", "chicken", "mighty moose"]}');
        response.setStatusCode(200);
        
        return response;
    }
}