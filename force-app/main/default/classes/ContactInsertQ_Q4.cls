public with sharing class ContactInsertQ_Q4 implements Queueable {
    public void execute(QueueableContext qc){
        List<Contact> ac = [SELECT Id FROM Contact WHERE LastName Like 'Test%'];
        /*
        Integer count =2000;
        for(Integer i=0;i<count;i++){
            ac.add(new Contact(LastName= 'Test Contact - ' + i+1));
        }
*/
        if(Schema.SObjectType.Contact.isDeletable()){
            Database.delete(ac);
        }
    }
}