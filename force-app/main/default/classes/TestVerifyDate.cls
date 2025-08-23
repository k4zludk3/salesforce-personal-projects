@isTest
private class TestVerifyDate {

    @isTest static void TestWichDate() {
        Date dateOne = System.today();
        Date dateTwo = System.today() + 25;
        Date valueDate = VerifyDate.CheckDates(dateOne, dateTwo);
        System.assertEquals(dateTwo, valueDate);
    }
    @isTest static void TestWichDate2 () 
    {
        Date dateOne = System.today();
        Date dateTwo = System.today() - 20;
        Integer totalDays = Date.daysInMonth(dateOne.year(), dateOne.month());
		Date lastDay = Date.newInstance(dateOne.year(), dateTwo.month(), totalDays);        
        Date valueDate = VerifyDate.CheckDates(dateOne, dateTwo);      
        System.assertEquals(lastDay, valueDate);

    }
    
    @isTest static void TestCountDate() {
        Date dateOne = System.today();
        date dateTwo = System.today() - 10;
        Boolean valueDate = VerifyDate.DateWithin30Days(dateOne, dateTwo);
        System.assertEquals(false, valueDate);
    }
    
    @isTest static void TestCountDate2() {
        Date dateOne = System.today() + 30;
        Date dateTwo = System.today() + 60;
        Boolean valueDate = VerifyDate.DateWithin30Days(dateOne, dateTwo);
        System.assertEquals(false, valueDate);        
    }
    
    @isTest static void TestCountDate3() {
        Date dateOne = System.today() + 40;
        Date dateTwo = System.today();
        Boolean valueDate = VerifyDate.DateWithin30Days(dateOne, dateTwo);
        System.assertEquals(true, valueDate);
    }
    
    @isTest static void TestDaysInMonth() {
        Date dateOne = System.today();
        integer totalDays = Date.daysInMonth(dateOne.year(), dateOne.month());
        Date lastDay = Date.newInstance(dateOne.year(), dateOne.month(), totalDays);
        Date valueDate = VerifyDate.SetEndOfMonthDate(dateOne);
        System.assertEquals(lastDay, valueDate);
    }
    
}