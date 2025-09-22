trigger ContactRollUpTrigger on Contact (after insert) {

    Set<Id> accountIds=new Set<Id>();

    if( Trigger.isInsert || Trigger.isUndelete) {
        
        for(Contact con : Trigger.new ){
            
            if(con.AccountId !=null){
                 accountIds.add(con.AccountId);                     
            }
        }
        
    }   
    
    if( Trigger.isUpdate || Trigger.isUndelete) {
        
        for(Contact con : Trigger.new ){
            
            if(con.AccountId !=null){
                 accountIds.add(con.AccountId);                     
            }
        }
        
    }  
    
    List<Account> accountsToUpdate=new List<Account>();
    
    for(Id accId : AccountIds){
        
        Integer totalCount=[SELECT count() FROM Contact WHERE AccountId = : accId];
        
        accountsToUpdate.add(new Account
                             (
                                Id=accId,
                              	Total_Contacts__c =totalCount                                       
                                        
                             ));
        
    }
    
    if (!accountsToUpdate.isEmpty()){
        
        update accountsToUpdate;
        
    }
}