public class ProductHandler {
    
    @InvocableMethod
    public static void createProduct(List<Request> r){
        List<RestfulWrapper> listInfo=callApi();
        List<Product__c> products=new List<Product__c>();
        
        
        for(RestfulWrapper m:listInfo){
            
            String description='';
            if(m.data!=null){
                
                   if(!String.isEmpty(m.data.generation)){
                                String keyDescription=m.data.generation;
                                description+='Generation'+': '+keyDescription+'\n';
                            }
                        if(!String.isEmpty(m.data.color)){
                                String keyDescription=m.data.color;
                                description+='Color'+': '+keyDescription+'\n';
                            }
                        if(!String.isEmpty(m.data.price)){
                                String keyDescription=m.data.price;
                                description+='price'+': '+keyDescription+'\n';
                            }
                        if(!String.isEmpty(m.data.capacity)){
                                String keyDescription=m.data.capacity;
                                description+='Capacity'+': '+keyDescription+'\n';
                            }
                        if(!String.isEmpty(m.data.screenSize)){
                                String keyDescription=m.data.screenSize;
                                description+='Screen Size'+': '+keyDescription+'\n';
                            }
                        if(!String.isEmpty(m.data.description)){
                                String keyDescription=m.data.description;
                                description+='Description'+': '+keyDescription+'\n';
                            }
                        if(!String.isEmpty(m.data.strapColour)){
                                String keyDescription=m.data.strapColour;
                                description+='Strap Colour'+': '+keyDescription+'\n';
                            }
                        if(!String.isEmpty(m.data.caseSize)){
                                String keyDescription=m.data.caseSize;
                                description+='Case Size'+': '+keyDescription+'\n';
                            }
            }
            
            Product__c c=new Product__c();
            c.Custom_Id__c=m.id;
            c.Name=m.name;
            c.Description__c=description;
            c.Lead__c=r[0].recordId;
            products.add(c);
        }
        
        insert products;
    }
    
    
    public class RestfulWrapper {
        public String id;
        public String name;
        public RestfulWrapperForData data;
    }
    
    public class RestfulWrapperForData{
        public String generation;
        public String color;
        public String price;
        public String capacity;
        public String screenSize;
        public String description;
        public String strapColour;
        public String caseSize;
      
         
    }
    
    
    public static List<RestfulWrapper> callApi(){
        Http http=new Http();
        HttpRequest request=new HttpRequest();
        request.setMethod('GET');
        request.setEndpoint('callout:RestFullApi/objects');
        HttpResponse response=http.send(request);
        system.debug(response.getBody());
        
        List<RestfulWrapper> listInfo=(List<RestfulWrapper>) JSON.deserialize(response.getBody(),List<RestfulWrapper>.class);
        return listInfo;
    }
    
    public class Request{
        @InvocableVariable(required=true) public String recordId;
        @InvocableVariable public String actionType;
    }
  
    
    
}