public class AnimalLocator {

    //Method for GET data from Service
    public static String getAnimalNameById(Integer idAnimal){
        
        String responseAnimal = '';
        
        //HTTP
        HTTP http = new HTTP();
        //HTTPRequest - Requisição do Serviço
        HTTPRequest request = new HTTPRequest();
        //define request for GET data - Endpoint and Method
       	request.setEndpoint('https://th-apex-http-callout.herokuapp.com/animals/' + idAnimal);
        request.setMethod('GET');
        //HTTPResponse - Resposta da Requisição do Serviço
        HTTPResponse response = http.send(request);
        System.debug('# response.getBody() > ' + response.getBody());
        System.debug('# response.getStatusCode() > ' + response.getStatusCode());
        
        //Se a Requisição tiver êxito, 200
        if(response.getStatusCode() == 200){
            //Converter JSON em um coleção(Map) do tipo de dados primitivos
            Map<String,Object> mapAnimals = (Map<String, Object>)JSON.deserializeUntyped(response.getBody());
            System.debug('');
            System.debug('#Map<String,Object> mapAnimals - JSON.deserializeUntyped(response.getBody()) >>> ' + mapAnimals);
            //Converter e Atribuir o valor da chave 'animal'
            Map<String, Object> mapAnimalsResult = (Map<String, Object>)mapAnimals.get('animal');
             System.debug('');
            System.debug('#Map<String, Object> mapAnimalsResult - getKey(animal) >>> ' + mapAnimalsResult);
            responseAnimal = string.valueOf(mapAnimalsResult.get('name'));
            System.debug('');
            System.debug('#String responseAnimal = string.valueOf(mapAnimalResult.get(name)) >>> ' + responseAnimal);
        }
        //Se a Requisição não tiver êxito
        else{
            System.debug('Inexpected Status Code: ' + response.getStatusCode() +' '+ response.getStatus());
        }
                      
        return responseAnimal;
    }
    
}