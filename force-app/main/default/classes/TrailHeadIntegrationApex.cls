public class TrailHeadIntegrationApex {

  public static void getDataFromService()
  { 
        //HTTP
        HTTP http = new HTTP();
        //HTTPRequest - Requisição HTTP para o Serviço
        HTTPRequest request = new HTTPRequest();
        request.setMethod('GET'); //Method HTTP for get Data from a External Service
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        //HTTPResponse - Resposta do Serviço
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
    
    public static void sendDataToService(){
        
        //HTTP - Protocolo de Comunicação
        HTTP http = new HTTP();
        //HTTPRequest - Requisição HTTP para o Serviço
        HTTPRequest request = new HTTPRequest();
        //define Object HTTPRequest - Endpoint, Method, Header, Body
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('POST'); //Method HTTP for submit data to the Service
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        //set the body as a JSON Object
        request.setBody('{"name":"mighty moose"}');
        //HTTPResponse - Resposta do Serviço
        HTTPResponse response = http.send(request);
        
        //Status 201 means that POST was sucessfull
        if(response.getStatusCode() == 201){
            System.debug(response.getBody());
            System.debug('Respose Sucessful >>>' + response.getStatusCode() + ' ' + response.getStatusCode());
        }else {
            System.debug('The status code returned was not expected' + response.getStatusCode() +' '+ response.getStatus());
        }

    }
    
}