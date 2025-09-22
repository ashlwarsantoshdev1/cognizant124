trigger TrackEmailChange on Contact (after update) {
    
    for(Contact con : Trigger.new){
        
        Contact oldCon=Trigger.oldMap.get(con.id);
        if(con.Email != oldCon.Email){    
            
         con.Description ='Email was updated from '+oldCon.Email+'to'+con.Email;
            
        }
    }

}