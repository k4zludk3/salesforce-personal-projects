public class ThailHeadCalloutSOAP {

    public static void calculatorService(){
        
        calculatorServices.CalculatorImplPort calc = new calculatorServices.CalculatorImplPort();
        Double x = 1.0;
        Double y = 2.0;
        Double result = calc.doAdd(x,y);
        System.debug('Result: ' + result);               
    }    
}