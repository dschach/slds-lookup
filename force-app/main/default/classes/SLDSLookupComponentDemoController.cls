public class SLDSLookupComponentDemoController {
	public contact con { get; set; }
	public String oppId { get; set; }
	public Account a { get; set; }

	/**
	 * Constructor
	 **/
	public SLDSLookupComponentDemoController() {
		a = new Account(Name = 'test Acct');
		con = new Contact(Account = a);
	}

	/**
	 * Method to create a record
	 **/
	public pagereference createRecord() {
		insert con;
		return new pagereference('/' + con.Id);
	}
}