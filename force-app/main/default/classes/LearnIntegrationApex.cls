public class LearnIntegrationApex {
    public static void makeCallout(){
        
        Http http=new Http();
        HttpRequest req=new HttpRequest();
        req.setEndpoint('https://global-warming.org/api/temperature-api');
        req.setMethod('GET');
        HttpResponse res=http.send(req);
        System.debug('res'+res);
        if(res.getStatusCode() == 200)
        {
            System.debug('Make a Callout to external System');
        }
    }
}