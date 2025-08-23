//Create an Apex class that returns an array (or list) of strings.
//Create an Apex class that returns an array (or list) of formatted strings ('Test 0', 'Test 1', ...). 
//The length of the array is determined by an integer parameter.
public class StringArrayTest {

    // ~~>Solution with Collection type List
    //Método Estático do Tipo Lista com uma Variável INT no Parâmetro
    public static List<String> generateStringArray(Integer n) {
        //Objeto "arrayNames" - uma Collection do tipo List
        List<String> arrayNames = new List<String> ();
        //Loop - FOR
            for(Integer i=0; i<n; i++) {
                //Add valores no Objeto Collection -"arrayNames"
                arrayNames.add('Test '+ i);
                
                //Saída dos Valores Add no Objeto Collection - "arrayNames"
                System.debug(arrayNames[i]);
            }
        return arrayNames;
    }
    
    //~~>Solution with Array
    /*     
     public static String[] generateStringArray(Integer n)

    {
        List<String> listString = new List<String>();
         for(Integer i=0;i<n;i++)
        {
           listString.add('Test '+i);
            System.debug(listString[i]);
        }
        return listString;

    }
*/
    
}