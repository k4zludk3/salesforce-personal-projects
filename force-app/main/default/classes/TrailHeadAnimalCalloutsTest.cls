@isTest
public class TrailHeadAnimalCalloutsTest {

    @isTest static void testGetCallout(){
        //Create Mock Response based on a static resource
        StaticResourceCalloutMock mock = new StaticResourceCalloutMock();
        mock.setStaticResource('GetAnimalResource');
        mock.setStatusCode(200);
        mock.setHeader('Content-Type', 'application/json;charset=UTF-8');
        //Associate the callout with a mock response
        Test.setMock(HttpCalloutMock.class, mock);
        //call Method to Test
        HTTPResponse resultResponse = AnimalCallouts.makeGetCallouts();
        
        //Verify Conditions
        //Verify the Mock Response is not null
        System.assertNotEquals(null, resultResponse, 'The callout returned a null response');
        //Verify Status Code
    	System.assertEquals(200, resultResponse.getStatusCode(), 'The Status Code is not 200');
        //Verify Content Type
        System.assertEquals('application/json;charset=UTF-8', resultResponse.getHeader('Content-Type'), 'The Content Type value is not Expected');
        
        //Verify the array contains 3 items
        Map<String, Object> mapAnimals = (Map<String,Object>)JSON.deserializeUntyped(resultResponse.getBody());
        List<Object> lstAnimals = (List<Object>)mapAnimals.get('animals');
        System.assertEquals(3,lstAnimals.size(),'The array should only contains 3 item');               
    }
    
    @isTest static void testPostCallout(){
        //Set mock callout class
        Test.setMock(HttpCalloutMock.class, new TrailHeadAnimalsHttpCalloutMock());
        //This causes a fake response to be sent from the class that implements HttCalloutMock
        HTTPResponse response = AnimalCallouts.makePostCallouts();
        //Verify Conditions
        String contentType = response.getHeader('Content-Type');
        System.assert(contentType == 'application/json');
        String actualResult = response.getBody();
        System.debug(actualResult);
        String expectedResult = '{"animals": ["majestic badger", "fluffy bunny", "scary bear", "chicken", "mighty moose"]}';
        System.assertEquals(actualResult, expectedResult);
        System.assertEquals(200, response.getStatusCode());
        
    }
}