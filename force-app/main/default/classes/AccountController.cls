public with sharing class AccountController {
    @AuraEnabled(cacheable=true)
    public static String getAccountName(Id accountId) {
        Account acc = [SELECT Name FROM Account WHERE Id = :accountId LIMIT 1];
        return acc.Name;
    }
    
    
    @AuraEnabled()
    public static list<Account> getAccounts1(Id accountId) {
        list<Account> accList = [SELECT id,Name FROM Account  ];
        return accList;
    }
    @AuraEnabled(cacheable=true) 
    public static list<Account> getAccounts2(Id accountId) {
        list<Account> accList=[select id,Name from Account LIMIT 15];
        return accList;
    }
}