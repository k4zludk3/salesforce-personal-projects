@isTest
public class ParkLocatorTest {

    @isTest static void testCountry(){
        
        test.startTest();
        //Set the mock callout class
        Test.setMock(WebServiceMock.class, new ParkServiceMock());
        
        String[] retorno = new String[]{};
        
        retorno = ParkLocator.country('India');
        
        System.assertEquals('India', retorno[0]);
        
        test.stopTest();

    }
    
}