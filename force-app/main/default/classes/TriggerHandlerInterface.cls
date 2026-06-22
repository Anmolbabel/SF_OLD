public virtual class TriggerHandlerInterface {
    public void run(){
        System.debug('Inside Interface ---> ' + String.valueOf(this));
        this.test();
    }
    
    public TriggerHandlerInterface(){
        System.debug('YOoo');
    }
    
    protected virtual void test(){}
}