import { LightningElement, wire } from 'lwc';

import getComplaints from '@salesforce/apex/AquaAlertComplaintController.getComplaints';
import getTotalComplaints from '@salesforce/apex/AquaAlertComplaintController.getTotalComplaints';
import getNewComplaints from '@salesforce/apex/AquaAlertComplaintController.getNewComplaints';
import getAssignedComplaints from '@salesforce/apex/AquaAlertComplaintController.getAssignedComplaints';
import getResolvedComplaints from '@salesforce/apex/AquaAlertComplaintController.getResolvedComplaints';

export default class AquaAlertDashboard extends LightningElement {

    complaints;
    error;

    totalComplaints = 0;
    newComplaints = 0;
    assignedComplaints = 0;
    resolvedComplaints = 0;

    @wire(getComplaints)
    wiredComplaints({ data, error }) {
        if (data) {
            this.complaints = data;
            this.error = undefined;
        } else if (error) {
            this.error = error;
            this.complaints = undefined;
        }
    }

    @wire(getTotalComplaints)
    wiredTotal({ data }) {
        if (data !== undefined) {
            this.totalComplaints = data;
        }
    }

    @wire(getNewComplaints)
    wiredNew({ data }) {
        if (data !== undefined) {
            this.newComplaints = data;
        }
    }

    @wire(getAssignedComplaints)
    wiredAssigned({ data }) {
        if (data !== undefined) {
            this.assignedComplaints = data;
        }
    }

    @wire(getResolvedComplaints)
    wiredResolved({ data }) {
        if (data !== undefined) {
            this.resolvedComplaints = data;
        }
    }
}