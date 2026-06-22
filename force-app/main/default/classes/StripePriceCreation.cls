public class StripePriceCreation {
	@future(callout=true)
    public static void createPrice(Id id){
        Map<String,String> priceQuanMap = new Map<String,String>();
        Map<String,List<String>> productMap = new Map<String,List<String>>();
        List<OpportunityLineItem> oLI  = [SELECT Name,OpportunityId,UnitPrice,Quantity FROM OpportunityLineItem WHERE OpportunityId =: id];
        
        for(OpportunityLineItem o:oLI){
            productMap.put(o.Name,new List<String>{String.ValueOf(o.UnitPrice),String.ValueOf(o.Quantity)});
        }

        for(String name : productMap.keySet()){
            HttpRequest req = new HttpRequest();
        
			req.setEndpoint('https://api.stripe.com/v1/prices');
        	req.setMethod('POST');
        	req.setHeader('Authorization','Bearer ' + 'sk_test_51T0yMl5Ta6oCCrvePsJY0vjR3o5yfTsSH3AsUiz04v1AuCTs0aZaFiXRTc8utEww0816SOoaQm2qu7xrjYKLI2Td00Kt6SxqQj' );
			String body = 'currency='+ EncodingUtil.urlencode('usd','UTF-8') + '&product_data[name]='+ EncodingUtil.urlencode(name,'UTF-8')+'&unit_amount='+ EncodingUtil.urlencode( productMap.get(name).get(0),'UTF-8');
            req.setBody(body);
			HttpResponse res = new HttpResponse();
			Http htp  = new Http();
			res = htp.send(req);
            String response = res.getBody().toString();
            Map<String,Object> m1 = (Map<String,Object>)json.deserializeUntyped(response);
            System.debug(m1.get('id'));
            priceQuanMap.put(String.ValueOf(m1.get('id')),productMap.get(name).get(1));
            
                
        }
        
        
        
    }
}