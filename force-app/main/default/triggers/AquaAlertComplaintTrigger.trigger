trigger AquaAlertComplaintTrigger on Complaint__c (after insert) {

    for (Complaint__c complaint : Trigger.new) {
        System.debug('New Complaint Created: ' + complaint.Name);
    }

}