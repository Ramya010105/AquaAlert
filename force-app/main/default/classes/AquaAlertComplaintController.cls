public with sharing class AquaAlertComplaintController {

    @AuraEnabled(cacheable=true)
    public static List<Complaint__c> getComplaints() {
        return [
            SELECT Id, Name, CreatedDate, Priority__c, Status__c
            FROM Complaint__c
            ORDER BY CreatedDate DESC
            LIMIT 50
        ];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getTotalComplaints() {
        return [SELECT COUNT() FROM Complaint__c];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getNewComplaints() {
        return [
            SELECT COUNT()
            FROM Complaint__c
            WHERE Status__c = 'New'
        ];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getAssignedComplaints() {
        return [
            SELECT COUNT()
            FROM Complaint__c
            WHERE Status__c = 'Assigned'
        ];
    }

    @AuraEnabled(cacheable=true)
    public static Integer getResolvedComplaints() {
        return [
            SELECT COUNT()
            FROM Complaint__c
            WHERE Status__c = 'Resolved'
        ];
    }
}