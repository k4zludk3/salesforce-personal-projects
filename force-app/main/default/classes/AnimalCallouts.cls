public class AnimalCallouts {
    
    //Method for GET data
    public static HTTPResponse makeGetCallouts(){
        
		//HTTP - Protocolo de Comunicação 
		HTTP http = new HTTP();
		//HTTPRequest - Requisição para o Serviço
		HTTPRequest request = new HTTPRequest();
		//define request for GET - Endpoint, Method
		request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
		request.setMethod('GET');
		//HTTPResponse - Resposta do serviço
		HTTPResponse response = http.send(request);

		////if the request is sucessfull, parse the JSON response
		if(response.getStatusCode() == 200){
			//Guardar os valores do response em uma Coleção(Map) de tipos primitivos
			Map<String, Object> mapAnimals = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
			//Converter os valores da chave 'animals' em um coleção(List)
			List<Object> listAnimal = (List<Object>)mapAnimals.get('animals');

            for(Object animal : listAnimal){
				System.debug('Animal: ' + animal );            
            }

        } else{
        	System.debug('Status code returned not expected: ' + response.getStatusCode() +' '+ response.getStatus());
		}	

		return response;
    }

    //Method for POST data
    public static HTTPResponse makePostCallouts(){
        
        //HTTP - Protocolo de Comunicação
        HTTP http = new HTTP();
        
        //HTTPRequest - Requisição para o Serviço
        HTTPRequest request = new HTTPRequest();
        //define request for POST - Endpoint, Method, Header, Body
        request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals');
        request.setMethod('POST');
        request.setHeader('Content-Type', 'application/json;charset=UTF-8');
        request.setBody('{"name":"mighty moose"}');
        
        //HTTPReponse - Resposta do Serviço
        HTTPResponse response = http.send(request);
        
        //if Request is sucessfull, 201
        if(response.getStatusCode() == 201){
            System.debug('Response: ' + response.getBody()); 
        }else{
            System.debug('Inexpected Status Code: ' + response.getStatusCode() + ' ' + response.getBody());
        }
        
        return response;
    }
    
}