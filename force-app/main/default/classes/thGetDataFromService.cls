public class thGetDataFromService {

    public static void getDataFromService(){
        
        //HTTP
        HTTP http = new HTTP();
        //HTTPRequest
        HTTPRequest request = new HTTPRequest();
        request.setMethod('GET');
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        //HTTPResponse
        HTTPResponse response = http.send(request);
        
        //if the request is sucessfull, parse the JSON response
        if(response.getStatusCode() == 200){
            //deserialize the JSON String, into collection of primitive data types.
            Map<String, Object> results = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
            //Cast the values in the 'animals' key as a list
            List<Object> animals = (List<Object>)results.get('animals');
            //DEBUG
            System.debug('Received the following animals:');
            for(Object animal : animals){
                System.debug('>Animal: ' + animal);
            }
        }
    }
    
}