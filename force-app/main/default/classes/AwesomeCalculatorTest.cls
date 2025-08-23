@isTest
public class AwesomeCalculatorTest {
	
    @isTest static void testAdd(){
        //Set the mock callout class
        Test.setMock(WebServiceMock.class, new CalculatorMockCallout());
        double x = 1.0;
        double y = 2.0;
        
        double resultAdd = AwesomeCalculator.add(x, y);
        
        System.assertEquals(3.0, resultAdd);
    }
}