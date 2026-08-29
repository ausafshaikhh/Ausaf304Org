trigger RollUpTrigger on Contact (after insert,after delete,after update) {
    
    if(Trigger.isDelete){
  
        RollupHandler.CountHandler(Trigger.old, Trigger.oldMap);
    }
    else{
        
        RollupHandler.CountHandler(Trigger.new, Trigger.oldMap);
    }
    
}