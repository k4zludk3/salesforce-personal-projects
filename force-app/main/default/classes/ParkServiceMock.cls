@isTest
global class ParkServiceMock implements WebServiceMock {
    
    //Implements Interface Method for class WebServiceMock - doInvoke method inheirited
    global static void doInvoke(Object stub,
                        Object request,
                        Map<String, Object> response,
                        String endPoint,
                        String soapAction,
                        String requestName,
                        String responseNS,
                        String responseName,
                        String type)
    {
        //identificar qual tipo da request
        if(request instanceOf ParkService.byCountry){ 
			//Create a fake response
			ParkService.byCountryResponse response_x = new ParkService.byCountryResponse();
            
            String[] countries = new String[]{'India'};
            
            response_x.return_x = countries;
            
            response.put('response_x', response_x);
            
        }
        
    }

}