@isTest
public class SLDSLookupComponentDemoControllerTest {
	@IsTest
	public static void createRecordTest() {
		SLDSLookupComponentDemoController controller = new SLDSLookupComponentDemoController();
		controller.con.Firstname = 'Test';
		controller.con.Lastname = 'SLDS Demo';

		Test.startTest();
		controller.createRecord();
		Test.stopTest();

		Contact result = [SELECT FirstName, LastName, AccountId FROM Contact WHERE Id = :controller.con.Id];
		System.assertEquals('Test', result.FirstName, 'The first name must match the input');
		System.assertEquals('SLDS Demo', result.LastName, 'The last name must match the input');
		System.assertEquals(null, result.AccountId, 'No Account is set when the user selects none');
	}
}