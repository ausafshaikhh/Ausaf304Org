public class RollupHandler {
    public static void CountHandler(List<Contact> c1,Map<Id,Contact> cmap){
        Set<Id> acc=getIds(c1,cmap);
        List<AggregateResult> agr=[Select count(Id), AccountId from Contact where accountId in:acc group by AccountId];
        List<Account> ac=new List<Account>();
        for(AggregateResult ag:agr){
            id accid=(Id)ag.get('AccountId');
            Account a1=new Account(Id=accid, NoOfContact__c=(integer)ag.get('expr0'));
            if(a1.Id!=null){
                ac.add(a1);
            }
            acc.remove(accid);    
        }        
        if(acc.size()>0){
            for(Id i:acc){
                Account a2=new Account(id=i,NoOfContact__c=0);
                if(a2.Id!=null){
                    ac.add(a2);
                }
            }
        }
        if(ac.size()>0){
            update ac;
        }
    }
     public static Set<Id> getIds(List<Contact> c1, Map<Id,Contact> cmap){
        Set<Id> a=new Set<Id>();
        for(Contact c:c1){
            a.add(c.AccountId); 
            
            if(Trigger.isUpdate && c.AccountId!=cmap.get(c.Id).AccountId){
                a.add(cmap.get(c.Id).AccountId);
            }
        }       
         return a;
    }
}