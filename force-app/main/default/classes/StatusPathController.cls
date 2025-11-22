/**
 * Controller class for the Status Path Indicator LWC component
 * Provides methods to dynamically fetch picklist values for any object field
 */
public with sharing class StatusPathController {

    /**
     * Retrieves picklist values for a specified field on an object
     * @param objectApiName The API name of the object (e.g., 'Opportunity', 'Lead')
     * @param fieldApiName The API name of the picklist field (e.g., 'StageName', 'Status')
     * @return List of PicklistOption wrapper objects containing label and value
     */
    @AuraEnabled(cacheable=true)
    public static List<PicklistOption> getPicklistValues(String objectApiName, String fieldApiName) {
        List<PicklistOption> options = new List<PicklistOption>();

        try {
            // Validate inputs
            if (String.isBlank(objectApiName) || String.isBlank(fieldApiName)) {
                throw new AuraHandledException('Object API Name and Field API Name are required.');
            }

            // Get the object type
            Schema.SObjectType objType = Schema.getGlobalDescribe().get(objectApiName);
            if (objType == null) {
                throw new AuraHandledException('Invalid object API name: ' + objectApiName);
            }

            // Get the field describe
            Schema.DescribeSObjectResult objDescribe = objType.getDescribe();
            Map<String, Schema.SObjectField> fieldMap = objDescribe.fields.getMap();

            if (!fieldMap.containsKey(fieldApiName.toLowerCase())) {
                throw new AuraHandledException('Invalid field API name: ' + fieldApiName + ' on object: ' + objectApiName);
            }

            Schema.SObjectField field = fieldMap.get(fieldApiName.toLowerCase());
            Schema.DescribeFieldResult fieldDescribe = field.getDescribe();

            // Verify it's a picklist field
            Schema.DisplayType fieldType = fieldDescribe.getType();
            if (fieldType != Schema.DisplayType.PICKLIST && fieldType != Schema.DisplayType.MULTIPICKLIST) {
                throw new AuraHandledException('Field ' + fieldApiName + ' is not a picklist field.');
            }

            // Get picklist values
            List<Schema.PicklistEntry> picklistEntries = fieldDescribe.getPicklistValues();

            for (Schema.PicklistEntry entry : picklistEntries) {
                if (entry.isActive()) {
                    options.add(new PicklistOption(entry.getLabel(), entry.getValue()));
                }
            }

            return options;

        } catch (Exception e) {
            throw new AuraHandledException('Error retrieving picklist values: ' + e.getMessage());
        }
    }

    /**
     * Wrapper class for picklist options
     */
    public class PicklistOption {
        @AuraEnabled
        public String label { get; set; }

        @AuraEnabled
        public String value { get; set; }

        public PicklistOption(String label, String value) {
            this.label = label;
            this.value = value;
        }
    }
}
