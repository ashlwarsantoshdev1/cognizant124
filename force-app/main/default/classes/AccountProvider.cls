public with sharing class   AccountProvider {
    
    public AccountProvider(){
        
    }
    @AuraEnabled 
    public static String createAccount(Account objAccount){
        try { 
            
            insert objAccount;
            return 'New Account Record created Successfully';
           
        }catch(exception e){ 
            throw new AuraHandledException(e.getMessage());
        }
    }
    
    /*public static void createAccount(String accName){
        try { 
            if(String.isNotBlank(accName))
            {
                Account objAcc=new Account(Name=accName);
                insert objAcc;
            }
        }catch(exception e){ 
            throw new AuraHandledException(e.getMessage());
        }
    }*/

}