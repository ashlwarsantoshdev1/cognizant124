@RestResource(urlMapping='/getDataFromOurSystem/')
global class exposingLearn {
    
    @httpget
    global static List<Contact> getContactData(){
        RestRequest req=RestContext.request;
        Map<String,String> mapOfData=req.params;
        String myReqId=mapOfData.get('sfId');
        system.debug('myReqId'+myReqId);
        List<Contact> conList=[select id,Name from Contact where id=: myReqId];
        return conList;
    }

}