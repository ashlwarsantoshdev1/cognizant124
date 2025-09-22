trigger OpportunityRollupTrigger on Opportunity (after insert,after update,after delete,after undelete) {
    
    Set<Id> AccountIds=new Set<Id>();
    
    if(Trigger.isInsert || Trigger.isUndelete){
        
        for(Opportunity Opp : Trigger.new){
            
            if(Opp.AccountId !=null){
                accountIds.add(Opp.AccountId);
            }
        }
    }
    
    if(Trigger.isUpdate){
        
        for( Opportunity opp : Trigger.new){
            
            if(opp.AccountId!=null){
                AccountIds.add(opp.AccountId);
            }
        }           
            
        for(Opportunity opp : Trigger.old){
            
            if(opp.AccountId!=null){
                accountIds.add(opp.AccountId);
            }
        }
        
    }
    
    if(Trigger.isDelete){
        
        for(Opportunity opp : Trigger.old){
            if(opp.AccountId!=null){
                accountIds.add(opp.AccountId);
            }
        }
    }
    
    
    Map<Id,Decimal> accountOppSum=new Map<Id,Decimal>();
    for(AggregateResult ar : [
        SELECT AccountId,SUM(Amount) total 
        FROM Opportunity 
        WHERE AccountId IN : accountIds
		GROUP BY AccountId
    ]){
        accountOppSum.put((id)ar.get('AccountId'),(Decimal)ar.get('total'));
    }
    
    //update Account Records
    List<Account> updateRecords=new List<Account>();
    
    for(Id accId : accountIds){
        
        Decimal totalAmount=accountOppSum.get(accId);
        
        //updateRecords.add ( new Account(    Id = accId,
       // Total_Opportunity_Amount__c =  totalAmount ! =null? totalamount = 0
        //)
        //)

        
    }
    
    
    
    
    
    
    

}