public with sharing class AccountInsertQ_Q4 implements Queueable {
    public void execute(QueueableContext qc){
        List<Account> ac = [SELECT ID From Account Where Name Like 'Test%'];
        /*
        Integer count =2000;
        for(Integer i=0;i<count;i++){
            ac.add(new Account(Name= 'Test Account - ' + i+1));
        }
*/

        if(Schema.SObjectType.Account.isDeletable()){
            Database.delete(ac);
            Id id =System.enqueueJob(new ContactInsertQ_Q4());
            System.debug('Contact Id  ' + id);
        }
    }
}