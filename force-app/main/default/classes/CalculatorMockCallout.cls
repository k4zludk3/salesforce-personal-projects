@isTest
global class CalculatorMockCallout implements WebServiceMock {
	
    //Implements Inteface Method WebServiceCallout
    global void doInvoke(Object stub,
                         Object request,
                         Map<String, Object> response,
                         String endPoint,
                         String soapAction,
                         String requestName,
                         String responseNS,
                         String responseName,
                         String type)
    {
                             
          //Create Fake Response you want to Send
          calculatorServices.doAddResponse response_x = new calculatorServices.doAddResponse();
          response_x.return_x = 3.0;
          response.put('response x', response_x);
        
         	
    }
    
}