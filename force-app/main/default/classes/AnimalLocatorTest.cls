@isTest
public class AnimalLocatorTest {
	
    @isTest static void testGetAnimalById(){
        //Set mock callout class
        Test.setMock(HttpCalloutMock.class, new AnimalLocatorMock());
        //Verify Test Return
        integer testId = 1;
        String responseActual = AnimalLocator.getAnimalNameById(testId);
        String responseExpected = 'chicken';
        System.assertEquals(responseActual, responseExpected);
    }
}