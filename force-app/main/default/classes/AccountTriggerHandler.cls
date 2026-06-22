public class AccountTriggerHandler extends TriggerHandlerInterface {
    List<Account> accList;
    Integer count =1;
    Map<Id,Account> accMap;
    public AccountTriggerHandler(){
        //System.debug('Assigning List');
        //accList = Trigger.New;
        //System.debug(accList);
        //System.debug('Assigned List');
        System.debug('Ran First');
    }
    
    public override void test(){
        
        System.debug('Inside AccountTriggerHandler  ----> ' + String.valueOf(this).substring(0,String.valueOf(this).indexOf(':')));
        //System.debug(Trigger.New);	
    }
    
    static public void check(){
        System.debug('Yooo');
    }
}