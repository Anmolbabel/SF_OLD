public class StripeProductCreation {
	@future(callout=true)
    public static void createProduct(Set<Id> oppId){
        /*
    	Set<Id> oppId = new Set<Id>();
        for(Opportunity o: oppList){
            oppId.add(o.Id);
        }
		*/
        List<Opportunity> oppList = [SELECT Email__c,Id FROM Opportunity WHERE Id IN : oppId];
        Map<Id,String> oppEmailMap = new Map<Id,String>();
        for(Opportunity o : oppList){
            oppEmailMap.put(o.Id,o.Email__c);
        }
        
        
        List<OpportunityLineItem> oLI  = [SELECT Name,OpportunityId,UnitPrice,Quantity FROM OpportunityLineItem WHERE OpportunityId IN: oppId];
        Map<Id,List<OpportunityLineItem>> oLIMap = new Map<Id,List<OpportunityLineItem>>();
        
        for(OpportunityLineItem o : oLI){
            if(oLIMap.containsKey(o.OpportunityId)){
                List<OpportunityLineItem> listOLI = oLIMap.get(o.OpportunityId);
                listOLI.add(o);
            }else{
                oLIMap.put(o.OpportunityId,new List<OpportunityLineItem>{o});
            }
        }
         
        for(Id key : oLIMap.keySet()){
            Map<String,List<Integer>> productMap = new Map<String,List<Integer>>();
            
            for(OpportunityLineItem o : oLIMap.get(key)){
                HttpRequest req = new HttpRequest();
        
        		req.setEndpoint('https://api.stripe.com/v1/products');
        		req.setMethod('POST');
        		req.setHeader('Authorization','Bearer ' + 'sk_test_51T0yMl5Ta6oCCrvePsJY0vjR3o5yfTsSH3AsUiz04v1AuCTs0aZaFiXRTc8utEww0816SOoaQm2qu7xrjYKLI2Td00Kt6SxqQj' );
				
                req.setBody('name=' + EncodingUtil.urlencode(o.Name,'UTF-8'));
                productMap.put(o.Name, new List<Integer>{Integer.ValueOf(o.UnitPrice * 100),Integer.ValueOf(o.Quantity)});
                HttpResponse res = new HttpResponse();
                Http htp  = new Http();
                res = htp.send(req);
                System.debug(res);
            }
            //PRice Creation
            
            Map<String,String> priceQuanMap = new Map<String,String>();
            for(String name : productMap.keySet()){
            HttpRequest req = new HttpRequest();
        
			req.setEndpoint('https://api.stripe.com/v1/prices');
        	req.setMethod('POST');
        	req.setHeader('Authorization','Bearer ' + 'sk_test_51T0yMl5Ta6oCCrvePsJY0vjR3o5yfTsSH3AsUiz04v1AuCTs0aZaFiXRTc8utEww0816SOoaQm2qu7xrjYKLI2Td00Kt6SxqQj' );
			String body = 'currency='+ EncodingUtil.urlencode('usd','UTF-8') + '&product_data[name]='+ EncodingUtil.urlencode(name,'UTF-8')+'&unit_amount='+  EncodingUtil.urlencode( String.ValueOf(productMap.get(name).get(0)),'UTF-8');
            req.setBody(body);
			HttpResponse res = new HttpResponse();
			Http htp  = new Http();
			res = htp.send(req);
            String response = res.getBody().toString();
            Map<String,Object> m1 = (Map<String,Object>)json.deserializeUntyped(response);
			System.debug(m1.get('id'));
            priceQuanMap.put(String.ValueOf(m1.get('id')),String.ValueOf(productMap.get(name).get(1)));
            
            }   
           //Link Creation
           
		Integer count =0;
        String body2 = '';
        for(String price : priceQuanMap.keySet()){
            if(count==0){
                body2 += 'line_items['+ EncodingUtil.urlencode(String.ValueOf(count),'UTF-8') + '][price]=' + EncodingUtil.urlencode(price,'UTF-8');
            }else{
                body2 += '&line_items['+ EncodingUtil.urlencode(String.ValueOf(count),'UTF-8') + '][price]=' + EncodingUtil.urlencode(price,'UTF-8');
            }
            
            body2+='&line_items[' + EncodingUtil.urlencode(String.ValueOf(count),'UTF-8') + '][quantity]=' + EncodingUtil.urlencode(priceQuanMap.get(price),'UTF-8');
            count++;
        }
        	
        HttpRequest req = new HttpRequest();
        
		req.setEndpoint('https://api.stripe.com/v1/payment_links');
		req.setMethod('POST');
		req.setHeader('Authorization','Bearer ' + 'sk_test_51T0yMl5Ta6oCCrvePsJY0vjR3o5yfTsSH3AsUiz04v1AuCTs0aZaFiXRTc8utEww0816SOoaQm2qu7xrjYKLI2Td00Kt6SxqQj' );
		req.setBody(body2);
		HttpResponse res = new HttpResponse();
		Http htp  = new Http();
		res = htp.send(req);
		String response = res.getBody().toString();
        
        Map<String,Object> responseMap = (Map<String,Object>)json.deserializeUntyped(response);
        System.debug(responseMap.get('url'));
             
                
        
		sendMail(oppEmailMap.get(key),String.ValueOf(responseMap.get('url')));
            
            
                
        }
        
        
                
        
    } 
    
    public static void sendMail(String email,String link){
        Messaging.SingleEmailMessage sm = new Messaging.SingleEmailMessage();
        List<String> emailaddress = new List<String>{email};
		sm.toAddresses  = emailaddress;
        sm.setSubject('Payment Link Generated');
        sm.plaintextbody = link;
        Messaging.sendEmail(new List<Messaging.SingleEmailMessage>{sm});
    }
    
}