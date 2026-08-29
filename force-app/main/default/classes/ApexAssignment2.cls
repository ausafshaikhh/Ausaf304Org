public class ApexAssignment2 {
    public static void method(String n){
        Account a=new Account(Name=n);
        insert a;
        List<Contact> c=[Select Id,LastName, AccountId from Contact where AccountId=Null Limit 1];
        List<Opportunity> o=[Select Id,Name,CloseDate,AccountId from Opportunity where AccountId=Null Limit 1];
        
        if(!c.isEmpty()){
            c[0].AccountId=a.Id;
            update c;
        }
        else{
            Contact c1=new Contact(LastName='hiName',AccountId=a.Id);
            insert c1;
        }
        
        if(!o.isEmpty()){
            o[0].AccountId=a.Id;
            o[0].Name=a.Name+' '+'Opportunity';
            o[0].CloseDate=Date.Today();
            update o;
        }
        else{
            Opportunity o1=new Opportunity(Name=a.Name,CloseDate=Date.Today(), AccountId=a.Id,StageName='Prospecting');
            insert o1;
        }
        
    }
}