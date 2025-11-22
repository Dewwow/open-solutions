/**
 * Test class for StatusPathController
 * Ensures proper functionality of picklist value retrieval
 */
@isTest
private class StatusPathControllerTest {

    @isTest
    static void testGetPicklistValues_ValidOpportunityStage() {
        // Test with Opportunity.StageName - a standard picklist field
        Test.startTest();
        List<StatusPathController.PicklistOption> options =
            StatusPathController.getPicklistValues('Opportunity', 'StageName');
        Test.stopTest();

        // Assert that we got some picklist values
        System.assertNotEquals(null, options, 'Options should not be null');
        System.assert(options.size() > 0, 'Should have at least one picklist value');

        // Verify structure of returned options
        for (StatusPathController.PicklistOption option : options) {
            System.assertNotEquals(null, option.label, 'Label should not be null');
            System.assertNotEquals(null, option.value, 'Value should not be null');
            System.assert(String.isNotBlank(option.label), 'Label should not be blank');
            System.assert(String.isNotBlank(option.value), 'Value should not be blank');
        }
    }

    @isTest
    static void testGetPicklistValues_ValidLeadStatus() {
        // Test with Lead.Status - another standard picklist field
        Test.startTest();
        List<StatusPathController.PicklistOption> options =
            StatusPathController.getPicklistValues('Lead', 'Status');
        Test.stopTest();

        // Assert that we got some picklist values
        System.assertNotEquals(null, options, 'Options should not be null');
        System.assert(options.size() > 0, 'Should have at least one picklist value');
    }

    @isTest
    static void testGetPicklistValues_ValidCaseStatus() {
        // Test with Case.Status
        Test.startTest();
        List<StatusPathController.PicklistOption> options =
            StatusPathController.getPicklistValues('Case', 'Status');
        Test.stopTest();

        // Assert that we got some picklist values
        System.assertNotEquals(null, options, 'Options should not be null');
        System.assert(options.size() > 0, 'Should have at least one picklist value');
    }

    @isTest
    static void testGetPicklistValues_InvalidObjectName() {
        // Test with invalid object name
        String errorMessage;

        Test.startTest();
        try {
            StatusPathController.getPicklistValues('InvalidObject__c', 'Status');
            System.assert(false, 'Should have thrown an exception');
        } catch (AuraHandledException e) {
            errorMessage = e.getMessage();
        }
        Test.stopTest();

        System.assertNotEquals(null, errorMessage, 'Should have received an error message');
        System.assert(errorMessage.contains('Invalid object API name'),
            'Error message should mention invalid object');
    }

    @isTest
    static void testGetPicklistValues_InvalidFieldName() {
        // Test with valid object but invalid field name
        String errorMessage;

        Test.startTest();
        try {
            StatusPathController.getPicklistValues('Opportunity', 'InvalidField__c');
            System.assert(false, 'Should have thrown an exception');
        } catch (AuraHandledException e) {
            errorMessage = e.getMessage();
        }
        Test.stopTest();

        System.assertNotEquals(null, errorMessage, 'Should have received an error message');
        System.assert(errorMessage.contains('Invalid field API name'),
            'Error message should mention invalid field');
    }

    @isTest
    static void testGetPicklistValues_NonPicklistField() {
        // Test with a non-picklist field (e.g., Name which is text)
        String errorMessage;

        Test.startTest();
        try {
            StatusPathController.getPicklistValues('Opportunity', 'Name');
            System.assert(false, 'Should have thrown an exception');
        } catch (AuraHandledException e) {
            errorMessage = e.getMessage();
        }
        Test.stopTest();

        System.assertNotEquals(null, errorMessage, 'Should have received an error message');
        System.assert(errorMessage.contains('not a picklist field'),
            'Error message should mention field is not a picklist');
    }

    @isTest
    static void testGetPicklistValues_BlankObjectName() {
        // Test with blank object name
        String errorMessage;

        Test.startTest();
        try {
            StatusPathController.getPicklistValues('', 'Status');
            System.assert(false, 'Should have thrown an exception');
        } catch (AuraHandledException e) {
            errorMessage = e.getMessage();
        }
        Test.stopTest();

        System.assertNotEquals(null, errorMessage, 'Should have received an error message');
        System.assert(errorMessage.contains('required'),
            'Error message should mention required fields');
    }

    @isTest
    static void testGetPicklistValues_BlankFieldName() {
        // Test with blank field name
        String errorMessage;

        Test.startTest();
        try {
            StatusPathController.getPicklistValues('Opportunity', '');
            System.assert(false, 'Should have thrown an exception');
        } catch (AuraHandledException e) {
            errorMessage = e.getMessage();
        }
        Test.stopTest();

        System.assertNotEquals(null, errorMessage, 'Should have received an error message');
        System.assert(errorMessage.contains('required'),
            'Error message should mention required fields');
    }

    @isTest
    static void testPicklistOption_Constructor() {
        // Test the PicklistOption wrapper class constructor
        Test.startTest();
        StatusPathController.PicklistOption option =
            new StatusPathController.PicklistOption('Test Label', 'Test Value');
        Test.stopTest();

        System.assertEquals('Test Label', option.label, 'Label should match');
        System.assertEquals('Test Value', option.value, 'Value should match');
    }
}
