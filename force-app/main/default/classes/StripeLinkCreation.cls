public class StripeLinkCreation {
	
    public static void createLink(Id id,Map<String,String> priceQuanMap){
        Integer count =0;
        String body = '';
        for(String price : priceQuanMap.keySet()){
            if(count==0){
                body += 'line_items['+ EncodingUtil.urlencode(String.ValueOf(count),'UTF-8') + '][price]=' + EncodingUtil.urlencode(price,'UTF-8');
            }else{
                body += '&line_items['+ EncodingUtil.urlencode(String.ValueOf(count),'UTF-8') + '][price]=' + EncodingUtil.urlencode(price,'UTF-8');
            }
            
            body+='&line_items[' + EncodingUtil.urlencode(String.ValueOf(count),'UTF-8') + '][quantity]=' + EncodingUtil.urlencode(priceQuanMap.get(price),'UTF-8');
            count++;
        }
        	
        HttpRequest req = new HttpRequest();
        
		req.setEndpoint('https://api.stripe.com/v1/payment_links');
		req.setMethod('POST');
		req.setHeader('Authorization','Bearer ' + 'sk_test_51T0yMl5Ta6oCCrvePsJY0vjR3o5yfTsSH3AsUiz04v1AuCTs0aZaFiXRTc8utEww0816SOoaQm2qu7xrjYKLI2Td00Kt6SxqQj' );
		req.setBody(body);
		HttpResponse res = new HttpResponse();
		Http htp  = new Http();
		res = htp.send(req);
		String response = res.getBody().toString();
        
        Map<String,Object> responseMap = (Map<String,Object>)json.deserializeUntyped(response);
        System.debug(responseMap.get('url'));
        
    }
    
}