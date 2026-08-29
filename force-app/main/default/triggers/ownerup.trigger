Trigger ownerup on user (after update)

{

set<User> deactUsrIds = new set<User>();
List<User> deactUser=new List<User>();
for(User usr: trigger.new)
   {

   if(!usr.isActive && usr.isActive != trigger.oldmap.get(usr.Id).IsActive)

   {

     deactUsrIds.add(usr);

    }

 }
    
    for(User u:deactUsrIds){
        deactUser.add(u);
        
    }
    
    


List<Account> appls =

[select Id, OwnerId from Account where OwnerId in :deactUsrIds];


if(appls != null && appls.size() > 0){

for(Account applicant: appls)

{

applicant.ownerId = trigger.newmap.get(applicant.ownerId).managerId;

}

}


update appls;

}