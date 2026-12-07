public with sharing class GoodAccountService {

    public static void updateAccounts() {
        List<Account> accounts =
            [SELECT Id, Name FROM Account];

        if (accounts.isEmpty()) {
            return;
        }

        update accounts;
    }
}