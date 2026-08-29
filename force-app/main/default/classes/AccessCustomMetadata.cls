public class AccessCustomMetadata {
    public static void CustomMetaData(){
        //Access Custom Metadeta
        List<Support_Tier__mdt> s=new List<Support_Tier__mdt>(); 
        s=[Select Default_Discount__c,Minimum_Spending__c,Support_Tier_Object__c from Support_Tier__mdt];
        
        //Access Custom Setting
        List<Custom_Example__c> s1=new List<Custom_Example__c>(); 
        s1=[Select Amount__c from Custom_Example__c];
        
        Double a=Custom_Example__c.getInstance().Amount__c;
        System.debug(a);
        
        //Access Custom Label
        String labelValue = System.Label.Hello;
        System.debug(labelValue);
        
        //Access Custom Permission
        if (FeatureManagement.checkPermission('ButtonPermission')) {
   			 System.debug('Has Permission');
		}else {
		     System.debug('no Permission');
       }

        
        
        
        
    }
}