public class BadAccountService {

	public static void updateAccounts() {

        List<Account> accs = [SELECT Id, Name FROM Account];

        for(Account a : accs){
            update a;
        }

    }    

}

// Testing Salesforce Code Analyzer on feature branch
// US-101: Testing changed-file analysis