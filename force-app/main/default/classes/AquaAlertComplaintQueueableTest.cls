@isTest
public class AquaAlertComplaintQueueableTest {

    @isTest
    static void testQueueableExecution() {

        Test.startTest();

        Id jobId = System.enqueueJob(
            new AquaAlertComplaintQueueable()
        );

        Test.stopTest();

        System.assertNotEquals(null, jobId);
    }
}