public class sendMail {
    public static void finish2(){
        Messaging.SingleEmailMessage sem = new Messaging.SingleEmailMessage();
        List<String> emailAddress = new List<String>{'ayushsharma04@cyntexa.com'};
        sem.toaddresses = emailAddress;
        sem.setSubject('Leads Conversion');
        sem.plaintextbody = 'HEllo';
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{sem});
    }
    
}