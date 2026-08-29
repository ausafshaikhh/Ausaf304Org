public class HttpHandler {
    public static void httpMethod(String param){
        Http http=new Http();
        HttpRequest request=new HttpRequest();
        request.setMethod('GET');
        request.setEndpoint('callout:RestFullApi/objects/'+param);
        HttpResponse response=http.send(request);
        system.debug(response.getBody());
        String dis='';
        Map<String,Object> jsonInfo=(Map<String,Object>) JSON.deserializeUntyped(response.getBody());
        for(String key: jsonInfo.keySet()){
            
            system.debug(key+'>'+jsonInfo.get(key));
            
            
        }
        
        if(jsonInfo.containsKey('data')){
            Object dataObject=jsonInfo.get('data');
            if(dataObject!=null){
                Map<String,Object> nestedObject=(Map<String,Object>)dataObject;
                for(String key:nestedObject.keySet()){
                    if(!String.isEmpty(key)){
                        system.debug(key+'>'+nestedObject.get(key));
                        if(nestedObject.get(key)!=null){
                            String keyDescription=String.valueOf(nestedObject.get(key));
                            dis+=key+':'+keyDescription+'\n';
                        }
                    }
                }
            }
        }
        
        Custom_Api_Object__c c=new Custom_Api_Object__c();
        c.Custom_Id__c=(String)jsonInfo.get('id');
        c.Name=(String)jsonInfo.get('name');
        c.Description__c=dis;
        insert c;
   
    }
}