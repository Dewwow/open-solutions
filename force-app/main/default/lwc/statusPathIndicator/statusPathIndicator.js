import { LightningElement, api, wire } from 'lwc';
import { getRecord, getFieldValue } from 'lightning/uiRecordApi';
import getPicklistValues from '@salesforce/apex/StatusPathController.getPicklistValues';

export default class StatusPathIndicator extends LightningElement {
    @api recordId;
    @api objectApiName;
    @api fieldApiName;
    @api orientation = 'horizontal'; // 'horizontal' or 'vertical'
    @api showLabels = true;
    @api completedColor = '#2e844a';
    @api currentColor = '#0176d3';
    @api upcomingColor = '#c9c9c9';

    stages = [];
    currentValue;
    errorMessage;
    isLoading = true;
    picklistValues = [];

    get containerClass() {
        return `status-path-container ${this.orientation}`;
    }

    @wire(getRecord, { recordId: '$recordId', fields: '$fieldToFetch' })
    wiredRecord({ error, data }) {
        if (data) {
            this.currentValue = getFieldValue(data, this.fieldToFetch);
            this.processStages();
        } else if (error) {
            this.errorMessage = 'Error loading record: ' + (error.body?.message || error.message);
            this.isLoading = false;
        }
    }

    get fieldToFetch() {
        if (this.objectApiName && this.fieldApiName) {
            return `${this.objectApiName}.${this.fieldApiName}`;
        }
        return null;
    }

    connectedCallback() {
        this.loadPicklistValues();
    }

    async loadPicklistValues() {
        if (!this.objectApiName || !this.fieldApiName) {
            this.errorMessage = 'Object API Name and Field API Name are required.';
            this.isLoading = false;
            return;
        }

        try {
            this.isLoading = true;
            const result = await getPicklistValues({
                objectApiName: this.objectApiName,
                fieldApiName: this.fieldApiName
            });

            this.picklistValues = result;
            this.processStages();
        } catch (error) {
            this.errorMessage = 'Error loading picklist values: ' + (error.body?.message || error.message);
            this.isLoading = false;
        }
    }

    processStages() {
        if (!this.picklistValues || this.picklistValues.length === 0) {
            return;
        }

        const currentIndex = this.picklistValues.findIndex(
            option => option.value === this.currentValue
        );

        this.stages = this.picklistValues.map((option, index) => {
            const isCompleted = index < currentIndex;
            const isCurrent = index === currentIndex;
            const isUpcoming = index > currentIndex;
            const isLast = index === this.picklistValues.length - 1;

            let status = 'upcoming';
            if (isCompleted) status = 'completed';
            if (isCurrent) status = 'current';

            return {
                label: option.label,
                value: option.value,
                order: index + 1,
                isCompleted,
                isCurrent,
                isUpcoming,
                isLast,
                status,
                circleClass: this.getCircleClass(status),
                labelClass: this.getLabelClass(status),
                connectorClass: this.getConnectorClass(status, isLast)
            };
        });

        this.isLoading = false;
    }

    getCircleClass(status) {
        let classes = 'stage-circle';
        classes += ` ${status}`;
        return classes;
    }

    getLabelClass(status) {
        let classes = 'stage-label';
        if (!this.showLabels) {
            classes += ' hidden';
        }
        classes += ` ${status}`;
        return classes;
    }

    getConnectorClass(status, isLast) {
        if (isLast) return '';

        let classes = 'stage-connector';
        classes += ` ${status}`;
        return classes;
    }
}
