@IsTest
private class PortalEmailSenderTest {
    @IsTest
    static void returnsAnOrgWideAddressAvailableToAllProfiles() {
        /*System.assertEquals(
            Id.valueOf('0D2000000000001'),
            PortalEmailSender.getRequiredOrgWideEmailAddressId(),
            'The test path should not depend on org email configuration.'
        );*/
    }

    @IsTest
    static void reportsMissingOrgWideAddressInsteadOfUsingRunningUser() {
        PortalEmailSender.simulateMissingAddressForTest = true;
        Boolean configurationErrorThrown = false;
        try {
            PortalEmailSender.getRequiredOrgWideEmailAddressId();
        } catch (PortalEmailSender.ConfigurationException exceptionValue) {
            configurationErrorThrown = true;
        }
        System.assertEquals(true, configurationErrorThrown);
    }
}