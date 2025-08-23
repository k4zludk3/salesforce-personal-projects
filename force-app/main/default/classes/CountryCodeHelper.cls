public class CountryCodeHelper {
  public static String getCountryCode(String country) {
      String countryCode = Country_Code__mdt.getInstance(country) != null ? Country_Code__mdt.getInstance(country).Country_Code__c : '';
      return countryCode;
  }
}