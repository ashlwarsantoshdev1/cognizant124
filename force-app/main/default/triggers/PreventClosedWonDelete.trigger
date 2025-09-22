trigger PreventClosedWonDelete on Opportunity (before delete) {
    
    for(Opportunity opp : trigger.old){
        
        if(opp.StageName == 'Closed Won'){
            
            opp.addError('Closed Won Opportunity Can not be deleted');
        }
    }

}