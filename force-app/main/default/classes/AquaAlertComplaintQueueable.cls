public class AquaAlertComplaintQueueable implements Queueable {

    public void execute(QueueableContext context) {

        List<Complaint__c> complaints = [
            SELECT Id, Name, Status__c
            FROM Complaint__c
            WHERE Status__c = 'New'
        ];

        System.debug('Total New Complaints: ' + complaints.size());

        for (Complaint__c c : complaints) {
            System.debug('Complaint Name: ' + c.Name);
        }
    }
}