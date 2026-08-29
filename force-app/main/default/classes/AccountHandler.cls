public class AccountHandler {
    @AuraEnabled(cacheable=true)
    public static List<Account> fetchAccounts(){
        return [Select Id,Name,Phone,Industry,Website from Account order by CreatedDate Desc Limit 5];
    }
    
    @AuraEnabled
    public static Account getAccount(){
        Account a=[Select Id,Name,Phone from Account order by CreatedDate desc];
        return a;
    }
    
    @AuraEnabled
    public static void createAccount(String name,String industry){
        Account a=new Account(Name=name,Industry=industry);
        insert a;
    }
    
    @AuraEnabled
    public static void updateAccount(Id id,String industry){
        Account a=[select Id, Industry from Account where Id=:id];
        a.Industry=industry;
        update a;
    }
    
    @AuraEnabled
    public static void updateAccountPhone(Id id,String phone){
        Account a=[select Id, Phone from Account where Id=:id];
        a.Phone=phone;
        update a;
    }
    
    @AuraEnabled
    public static void deleteAccount(Id i){
        Account a=[Select Id from Account where Id=:i];
        delete a;
    }
    
}