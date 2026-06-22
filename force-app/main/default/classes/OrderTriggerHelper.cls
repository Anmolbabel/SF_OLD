public class OrderTriggerHelper {
    public static void checkProducts(List<Order> orderList){
        Map<Id,Map<String,String>> stringMap = new Map<Id,Map<String,String>>();
        List<String> productNames = new List<String>();
        for(Order o : orderList){
            List<String> str = o.Products__c.split(',');
            Set<String> strAfterQuantitySeparation=new Set<String>();
            
            for(String s : str){
                if(stringMap.containsKey(o.Id)){
                    if(stringMap.get(o.Id).containsKey(s)){
                    	System.debug('Error');
                	}else{
                        stringMap.get(o.Id).put(s.trim().substringBefore('('),s.substringBetween('(',')'));
                        productNames.add(s.trim().substringBefore('('));
                    	//stringMap.put(o.Id,new Map<String,String>{s.trim().substringBefore('(')=>s.substringBetween('(',')')});
                	}
                }else{
                    stringMap.put(o.Id,new Map<String,String>{s.trim().substringBefore('(')=>s.substringBetween('(',')')}); 
                    productNames.add(s.trim().substringBefore('('));
                }
                
                
                /*
                if(strAfterQuantitySeparation.contains(s)){
                    //error
                    System.debug('error');
                }else{
                    strAfterQuantitySeparation.add(s.trim().substringBefore('('));
                }
				*/
                
            }
            
        }
        
        List<Product2> product2List = [SELECT Name FROM Product2 WHERE Name IN : productNames];
        
        if(product2List.size()==productNames.size()){
            
        }else{
            
        }
        
        System.debug(stringMap);
        
    }
    
    public static void callAPI(Map<String,String> strMap){
        HttpRequest req = new HttpRequest();
        
		req.setEndpoint('https://invoice-generator.com');
		req.setMethod('POST');
		req.setHeader('Authorization','Bearer ' + 'sk_OFvIZC39WKqVEgsg1GuC6tphC0q77T8y' );
        
        String body = 'from=Anmol&to=John&items[0][name]=Item1&items[0][quantity]=12&items[0][unit_cost]=123';
        req.setBody(body);
		HttpResponse res = new HttpResponse();
		Http htp  = new Http();
		res = htp.send(req);
		System.debug(res);
        if(res.getStatusCode() == 200 && res.getbody() != null)
        {   
            Order o = [SELECT Id FROM Order WHERE Id = '801fj00000j4dnKAAQ'];
            //String body3 = EncodingUtil.base64Encode(res.getBodyAsBlob());
            //System.debug(body3);
            //Blob body2 = Blob.toPDF(body3);
            
            ContentVersion contentVersion = new ContentVersion();
            contentVersion.Title = 'Profile3.pdf';
            contentVersion.PathOnClient = 'Profile3.pdf';
            contentVersion.VersionData= res.getBodyAsBlob();
            //contentVersion.IsMajorVersion = true;
            contentVersion.FirstPublishLocationId = o.Id;
            
            insert contentVersion;
            //System.debug(body2);
        }
			
    }
    
    
}