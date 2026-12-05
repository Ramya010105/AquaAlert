@isTest
public class AquaAlertComplaintControllerTest {

    @isTest
    static void testGetComplaints() {

        Complaint__c complaint = new Complaint__c(
            Complaint_Type__c = 'Water Leakage',
            Priority__c = 'High',
            Status__c = 'New',
            Reported_Date__c = Date.today(),
            Contact_Number__c = '9876543210'
        );

        insert complaint;

        Test.startTest();
        List<Complaint__c> results =
            AquaAlertComplaintController.getComplaints();
        Test.stopTest();

        System.assertNotEquals(null, results);
        System.assert(results.size() > 0);
    }
}