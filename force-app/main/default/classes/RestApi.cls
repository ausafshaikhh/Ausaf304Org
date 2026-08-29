@RestResource(urlMapping='/accmngt')
global class RestApi {
    
    @httpGet
    global static List<Account> accountwithIndustry(){
        
        Map<String,String> m=RestContext.request.params;
        List<Account> a=new List<Account>();
        if(m.isEmpty()){
            a=[select Name,Industry,AccountNumber from Account];
        }
        else{
            String I=m.get('Industry');
            a=[select Name,Industry,AccountNumber from Account where Industry=:I];
            
        }
        return a;
    }
   
}