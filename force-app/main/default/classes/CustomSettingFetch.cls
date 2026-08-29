public class CustomSettingFetch {
    public static void print(){
        Id profileId = [select id from profile where name = 'Standard User'  limit 1].id;
        Custom_Example__c cs = Custom_Example__c.getValues(profileId);
         System.debug(cs);
    }
}