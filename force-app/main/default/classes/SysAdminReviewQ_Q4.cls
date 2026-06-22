public with sharing class SysAdminReviewQ_Q4 implements Queueable{
   public void execute(QueueableContext qc){
       Task a =new Task(Subject = 'Other', OwnerId ='005fj00000C4W0oAAF');
       if(Schema.SObjectType.Task.isCreateable()){
            Database.insert(a);
       } 
   }
}