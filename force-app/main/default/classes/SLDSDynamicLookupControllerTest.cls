@isTest
private class SLDSDynamicLookupControllerTest {
	private static String TestuserName = 'SLDSDemoUser@lkatney.com';

	@isTest
	private static void generateObjectLabelPluralTest() {
		SLDSDynamicLookupController controller = new SLDSDynamicLookupController();
		controller.objectName = 'Account';
		System.assertEquals('Accounts', controller.objectLabelPlural);
	}

	@isTest
	private static void generateUniqueComponentIdTest() {
		SLDSDynamicLookupController controller = new SLDSDynamicLookupController();
		controller.Label = 'Set Account';
		System.assertEquals('setaccount', controller.uniqueComponentId);
	}

	@isTest
	private static void searchTest() {
		setupUser();
		List<SLDSDynamicLookupController.Wrapper> lst = SLDSDynamicLookupController.search('User', 'Username,Name', 'Name(Username)', 'field->smallPhotoUrl', 'SLDS', null, null);
		System.assertEquals(1, lst.size());
	}

	@isTest
	private static void loadComponentTest() {
		User u = setupUser();
		SLDSDynamicLookupController controller = new SLDSDynamicLookupController();

		Test.startTest();
		controller.objectName = 'User';
		controller.fieldApiNames = 'Username,Name';
		controller.displayPattern = 'Name(Username)';
		controller.photoValue = 'field->smallPhotoUrl';
		controller.setField = u.Id;
		Test.stopTest();

		System.assertNotEquals(null, controller.displayValue);
		System.assertNotEquals(null, controller.photoUrl);
	}

	private static User setupUser() {
		Profile p = [SELECT Id FROM Profile WHERE Name = 'System Administrator'];
		User u = new User(
			Alias = 'standt',
			Email = TestuserName,
			EmailEncodingKey = 'UTF-8',
			LastName = 'Testing',
			LanguageLocaleKey = 'en_US',
			LocaleSidKey = 'en_US',
			ProfileId = p.Id,
			TimeZoneSidKey = 'America/Los_Angeles',
			UserName = TestuserName
		);
		insert u;
		return u;
	}
}