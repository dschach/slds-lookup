public class SLDSLookupComponentDemoController {
	public contact con { get; set; }
	public String oppId { get; set; }

	/**
	 * Constructor
	 **/
	public SLDSLookupComponentDemoController() {
		Account a = new Account(Name = 'test Acct');
		insert a;
		con = new Contact(AccountId = a.Id);
	}

	/**
	 * Method to create a record
	 **/
	public pagereference createRecord() {
		insert con;
		return new pagereference('/' + con.Id);
	}
}