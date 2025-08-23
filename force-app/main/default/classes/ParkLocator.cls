public class ParkLocator {

    public static String[] country(String setCountry){
        
        /*
		Create a class called 'ParkLocator' that has a 'country' method that uses the 'ParkService' class and returns an array of available 
		park names for a particular country passed to the web service. Possible country names that can be passed to the web service 
		include Germany, India, Japan and United States.
		*/
        
        //Callout
        ParkService.ParksImplPort parks = new ParkService.ParksImplPort();
            
        return parks.byCountry(setCountry);    
                        
    }
   
    
}