@isTest
public class AquaAlertComplaintTriggerTest {

    @isTest
    static void testComplaintCreation() {

        Complaint__c complaint = new Complaint__c(
            Complaint_Type__c = 'Water Leakage',
            Priority__c = 'High',
            Status__c = 'New',
            Reported_Date__c = Date.today(),
            Contact_Number__c = '9876543210'
        );

        Test.startTest();
        insert complaint;
        Test.stopTest();

        Complaint__c insertedComplaint = [
            SELECT Id, Name
            FROM Complaint__c
            WHERE Id = :complaint.Id
        ];

        System.assertNotEquals(null, insertedComplaint.Id);
        System.assertNotEquals(null, insertedComplaint.Name);
    }
}