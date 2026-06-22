public class EmployeeTriggerHelper {

    public static void validate(List<Employee__c> employeeList){
        //System.debug(employeeList.get(0).RecordType.Name);

        Id recordTypeBAId;
        Id recordTypeDevId;
        
        Set<Id> parentId = new Set<Id>();
        
        for(Employee__c e : employeeList){
            if(e.Employee__c !=null){
                parentId.add(e.Employee__c);
            }
        }
        
        System.debug(parentId);
        List<AggregateResult> agList = [SELECT Count(Id),Employee__r.Id emp FROM Employee__c WHERE Employee__r.Id IN : parentId Group BY Employee__r.Id];
        List<Employee__c> parentList = [SELECT RecordType.Name,RecordTypeId  FROM Employee__c WHERE Id IN : parentId];
        Map<Id,Employee__c> parentMap = new Map<Id,Employee__c>();
        for(Employee__c e : parentList){
            if(recordTypeBAId!=null && e.RecordType.Name == 'BA'){
                recordTypeBAId = e.RecordTypeId;
                System.debug('BA---> '+ recordTypeBAId);
            }else if (recordTypeDEVId !=null && e.RecordType.Name == 'Developer'){
                recordTypeDEVId = e.RecordTypeId;
                System.debug('DEv--> '+ recordTypeDEVId);
            }
            
            parentMap.put(e.Id,e);
        }
        
        
        
        for(Employee__c e : employeeList){
            if(e.Employee__c!=null){
                if(e.RecordTypeId == parentMap.get(e.Employee__c).RecordTypeId && parentMap.get(e.Employee__c).RecordType.Name !='BA' ){
                e.addError('Dev Cannot be a parent');
            	}
            }
            
        }
        
        
        Map<Id,Employee__c> employeeMapWithParentId = new Map<Id,Employee__c>();
        
        for(Employee__c e : employeeList){
            if(e.Employee__c !=null){
                employeeMapWithParentId.put(e.Employee__c,e);
            }
        }
        
        for(AggregateResult ag : agList){
            if(employeeMapWithParentId.containsKey((Id) ag.get('emp'))){
                employeeMapWithParentId.get((Id) ag.get('emp')).addError('Already a Child Present');
            }
        }

    }
    
    
    public static void afterInsertUpdate(List<Employee__c> employeeList){
        Set<Id> parentId  = new Set<Id>();
        
        for(Employee__c e : employeeList){
            if(e.Employee__c !=null){
                parentId.add(e.Employee__c);
            }
        }
        
        List<Employee__c> parentEmployee = [SELECT BA_Score__c,DEV_Score__c,Max_BA_Score__c,Max_DEV_Score__c,Sum_BA_Score__c,Sum_DEV_Score__c FROM Employee__c WHERE Id IN : parentId];
        Map<Id,Employee__c> parentMap = new Map<Id,Employee__c>();
        
        for(Employee__c e : parentEmployee){
            parentMap.put(e.Id,e);
        }
        
        for(Employee__c e : employeeList){
            
            if(e.Employee__c!=null){
                // BA Score
                if(e.BA_Score__c !=null){
                if(parentMap.get(e.Employee__c).Sum_DEV_Score__c != null){
                    parentMap.get(e.Employee__c).Sum_BA_Score__c += e.BA_Score__c;
                }else{
                    parentMap.get(e.Employee__c).Sum_BA_Score__c = e.BA_Score__c;
                }
                
                if(e.Max_BA_Score__c !=null){
                    Integer Max=0;
                    if(e.Max_BA_Score__c > e.BA_Score__c){
                        parentMap.get(e.Employee__c).Max_BA_Score__c = e.Max_BA_Score__c;
                    }else{
                        parentMap.get(e.Employee__c).Max_BA_Score__c = e.BA_Score__c;
                    }
                }else{
                    parentMap.get(e.Employee__c).Max_BA_Score__c = e.BA_Score__c; 
                }
            }
            // DEV Score
            // 
            
            if(e.DEV_Score__c !=null){
                if(parentMap.get(e.Employee__c).Sum_DEV_Score__c != null){
                    parentMap.get(e.Employee__c).Sum_DEV_Score__c += e.DEV_Score__c;
                }else{
                    parentMap.get(e.Employee__c).Sum_DEV_Score__c = e.DEV_Score__c;
                }
                
                if(e.Max_DEV_Score__c !=null){
                    if(e.Max_BA_Score__c > e.BA_Score__c){
                        parentMap.get(e.Employee__c).Max_DEV_Score__c = e.Max_DEV_Score__c;
                    }else{
                        parentMap.get(e.Employee__c).Max_DEV_Score__c = e.DEV_Score__c;
                    }
                }else{
                    parentMap.get(e.Employee__c).Max_DEV_Score__c = e.DEV_Score__c; 
                }
            }
              
                
            }
            
            
            
        }
		Database.update(parentMap.Values());        
    }
    
    public static void afterUpdate(Map<Id,Employee__c> employeeOldMap , List<Employee__c> employeeNewList){
        
        Set<Id> parentId = new Set<Id>();
        Set<Id> scoreChangeId = new Set<Id>();
        
        for(Employee__c e : employeeNewList){
            if(e.Employee__c != employeeOldMap.get(e.Id).Employee__c){
                if(employeeOldMap.get(e.Id).Employee__c !=null){
                    scoreChangeId.add(employeeOldMap.get(e.Id).Employee__c);
                }
            }
            scoreChangeId.add(e.Employee__c);
        }
        System.debug(scoreChangeId);
        List<Employee__c> parentEmployee = [SELECT BA_Score__c,DEV_Score__c,Max_BA_Score__c,Max_DEV_Score__c,Sum_BA_Score__c,Sum_DEV_Score__c FROM Employee__c WHERE Id IN : scoreChangeId];
        Map<Id,Employee__c> parentMap = new Map<Id,Employee__c>();
        for(Employee__c e : parentEmployee){
            parentMap.put(e.Id,e);
        }
        
        
        for(Employee__c e : employeeNewList){
            if(e.Employee__c!=null){
                
                if(e.Employee__c != employeeOldMap.get(e.Id).Employee__c ){
                    // Update Old Parent
					//System.debug('Updated Old Parent Inside ');
                    if(employeeOldMap.get(e.Id).Employee__c !=null){
                        System.debug('Updated Old Parent');
                        parentMap.get(employeeOldMap.get(e.Id).Employee__c ).Sum_BA_Score__c =0;
						parentMap.get(employeeOldMap.get(e.Id).Employee__c ).Sum_DEV_Score__c =0;
						parentMap.get(employeeOldMap.get(e.Id).Employee__c ).Max_BA_Score__c =0;
						parentMap.get(employeeOldMap.get(e.Id).Employee__c ).Max_DEV_Score__c =0;
                    }

                    
                    //Update New Parent
                    System.debug('Updated New Parent');
                    if(e.BA_Score__c !=null){
                        parentMap.get(e.Employee__c).Sum_BA_Score__c = e.BA_Score__c;
                    }
                    if(e.Sum_BA_Score__c!=null){
                        if(parentMap.get(e.Employee__c).Sum_BA_Score__c !=null){
                            parentMap.get(e.Employee__c).Sum_BA_Score__c+= e.Sum_BA_Score__c;
                        }else{
                            parentMap.get(e.Employee__c).Sum_BA_Score__c = e.Sum_BA_Score__c;
                        }
                    }
                    
                    if(e.DEV_Score__c !=null){
                        parentMap.get(e.Employee__c).Sum_DEV_Score__c = e.DEV_Score__c;
                    }
                    if(e.Sum_DEV_Score__c!=null){
                        if(parentMap.get(e.Employee__c).Sum_DEV_Score__c !=null){
                            parentMap.get(e.Employee__c).Sum_DEV_Score__c+= e.Sum_DEV_Score__c;
                        }else{
                            parentMap.get(e.Employee__c).Sum_DEV_Score__c = e.Sum_DEV_Score__c;
                        }
                    }
                    
                    if(e.BA_Score__c > e.Max_BA_Score__c){
                        parentMap.get(e.Employee__c).Max_BA_Score__c = e.BA_Score__c;
                    }else{
                        parentMap.get(e.Employee__c).Max_BA_Score__c = e.Max_BA_Score__c;
                    }
                    
                    if(e.DEV_Score__c > e.Max_DEV_Score__c){
                        parentMap.get(e.Employee__c).Max_DEV_Score__c = e.DEV_Score__c;
                    }else{
                        parentMap.get(e.Employee__c).Max_DEV_Score__c = e.Max_DEV_Score__c;
                    }
                    
                }
                
                
                if(employeeOldMap.get(e.Id).BA_Score__c != e.BA_Score__c  || employeeOldMap.get(e.Id).Sum_BA_Score__c != e.Sum_BA_Score__c){
                    if(e.Sum_BA_Score__c !=null && e.BA_Score__c!=null){
                        parentMap.get(e.Employee__c).Sum_BA_Score__c = e.BA_Score__c +  e.Sum_BA_Score__c;
                    }else if(e.BA_Score__c !=null){
                        parentMap.get(e.Employee__c).Sum_BA_Score__c = e.BA_Score__c;
                    }else if(e.Sum_BA_Score__c!=null){
                        parentMap.get(e.Employee__c).Sum_BA_Score__c =  e.Sum_BA_Score__c;
                    }
                    
                    if(e.BA_Score__c !=null){
                        if(e.Max_BA_Score__c !=null){
                            if(e.BA_Score__c > e.Max_BA_Score__c){
                       			parentMap.get(e.Employee__c).Max_BA_Score__c = e.BA_Score__c;
                   			}else{
                       			parentMap.get(e.Employee__c).Max_BA_Score__c = e.Max_BA_Score__c;
                   			}
                        }else{
                            parentMap.get(e.Employee__c).Max_BA_Score__c = e.BA_Score__c;
                        }
                        
                    }else{
                        parentMap.get(e.Employee__c).Max_BA_Score__c = e.Max_BA_Score__c;
                    }
                    
                
            }
             /*
                if(employeeOldMap.get(e.Id).Sum_BA_Score__c != e.Sum_BA_Score__c){
                if(employeeOldMap.get(e.Id).Sum_BA_Score__c==null){
                    if(parentMap.get(e.Employee__c).Sum_BA_Score__c !=null){
                    	parentMap.get(e.Employee__c).Sum_BA_Score__c += e.Sum_BA_Score__c;
                	}else{
                    	parentMap.get(e.Employee__c).Sum_BA_Score__c= e.Sum_BA_Score__c;
                	}
                }else{
					if(parentMap.get(e.Employee__c).Sum_BA_Score__c==null){
                        parentMap.get(e.Employee__c).Sum_BA_Score__c = e.Sum_BA_Score__c;
                    }else{
						parentMap.get(e.Employee__c).Sum_BA_Score__c -= employeeOldMap.get(e.Id).Sum_BA_Score__c;
                    	parentMap.get(e.Employee__c).Sum_BA_Score__c += e.Sum_BA_Score__c;
                    }
                }
            }
*/
                
                if(employeeOldMap.get(e.Id).DEV_Score__c != e.DEV_Score__c || e.Sum_DEV_Score__c != employeeOldMap.get(e.Id).Sum_DEV_Score__c){
                    
                    if(e.Sum_DEV_Score__c !=null && e.DEV_Score__c!=null){
                        parentMap.get(e.Employee__c).Sum_DEV_Score__c = e.DEV_Score__c +  e.Sum_DEV_Score__c;
                    }else if(e.DEV_Score__c !=null){
                        parentMap.get(e.Employee__c).Sum_DEV_Score__c = e.DEV_Score__c;
                    }else if(e.Sum_DEV_Score__c!=null){
                        parentMap.get(e.Employee__c).Sum_DEV_Score__c =  e.Sum_DEV_Score__c;
                    }
                    
                    if(e.DEV_Score__c !=null){
                        if(e.Max_DEV_Score__c !=null){
                            System.debug(e.Max_DEV_Score__c);
                            if(e.DEV_Score__c > e.Max_DEV_Score__c){
                       			parentMap.get(e.Employee__c).Max_DEV_Score__c = e.DEV_Score__c;
                   			}else{
                       			parentMap.get(e.Employee__c).Max_DEV_Score__c = e.Max_DEV_Score__c;
                   			}
                        }else{
                            parentMap.get(e.Employee__c).Max_DEV_Score__c = e.DEV_Score__c;
                        }
                        
                    }else{
                         parentMap.get(e.Employee__c).Max_DEV_Score__c = e.Max_DEV_Score__c;
                    }

            }
                
                
                
                /*
                if(employeeOldMap.get(e.Id).Sum_DEV_Score__c !=e.Sum_DEV_Score__c ){
                if(employeeOldMap.get(e.Id).Sum_DEV_Score__c==null){
                    if(parentMap.get(e.Employee__c).Sum_DEV_Score__c !=null){
                    	parentMap.get(e.Employee__c).Sum_DEV_Score__c += e.Sum_DEV_Score__c;
                	}else{
                    	parentMap.get(e.Employee__c).Sum_DEV_Score__c= e.Sum_DEV_Score__c;
                	}
                }else{
                    if(parentMap.get(e.Employee__c).Sum_DEV_Score__c==null){
                        parentMap.get(e.Employee__c).Sum_DEV_Score__c = e.Sum_DEV_Score__c;
                    }else{
						parentMap.get(e.Employee__c).Sum_DEV_Score__c -= employeeOldMap.get(e.Id).Sum_DEV_Score__c;
                    	parentMap.get(e.Employee__c).Sum_DEV_Score__c += e.Sum_DEV_Score__c;
                    }
					
                }
            }
                
               
                if(employeeOldMap.get(e.Id).Max_DEV_Score__c !=e.Max_DEV_Score__c ){
                if(employeeOldMap.get(e.Id).Max_DEV_Score__c==null){
                    if(parentMap.get(e.Employee__c).Max_DEV_Score__c !=null){
                    	parentMap.get(e.Employee__c).Max_DEV_Score__c += e.Max_DEV_Score__c;
                	}else{
                    	parentMap.get(e.Employee__c).Sum_DEV_Score__c= e.Sum_DEV_Score__c;
                	}
                }else{
                    if(parentMap.get(e.Employee__c).Sum_DEV_Score__c==null){
                        parentMap.get(e.Employee__c).Sum_DEV_Score__c = e.Sum_DEV_Score__c;
                    }else{
						parentMap.get(e.Employee__c).Sum_DEV_Score__c -= employeeOldMap.get(e.Id).Sum_DEV_Score__c;
                    	parentMap.get(e.Employee__c).Sum_DEV_Score__c += e.Sum_DEV_Score__c;
                    }
					
                }
            }
               */        
               if(employeeOldMap.get(e.Id).Max_BA_Score__c!=e.Max_BA_Score__c){
                   if(e.BA_Score__c > e.Max_BA_Score__c){
                       parentMap.get(e.Employee__c).Max_BA_Score__c = e.BA_Score__c;
                   }else{
                       parentMap.get(e.Employee__c).Max_BA_Score__c = e.Max_BA_Score__c;
                   }
					
               }
                       
				if(employeeOldMap.get(e.Id).Max_DEV_Score__c!=e.Max_DEV_Score__c){
                   if(e.DEV_Score__c > e.Max_DEV_Score__c){
                       parentMap.get(e.Employee__c).Max_DEV_Score__c = e.DEV_Score__c;
                   }else{
                       parentMap.get(e.Employee__c).Max_DEV_Score__c = e.Max_DEV_Score__c;
                   }
					
				}
                
            }
            
            else{
                if(employeeOldMap.get(e.Id).Employee__c !=null){
                    System.debug('Old Parent Employee != null');
                        parentMap.get(employeeOldMap.get(e.Id).Employee__c ).Sum_BA_Score__c =0;
						parentMap.get(employeeOldMap.get(e.Id).Employee__c ).Sum_DEV_Score__c =0;
						parentMap.get(employeeOldMap.get(e.Id).Employee__c ).Max_BA_Score__c =0;
						parentMap.get(employeeOldMap.get(e.Id).Employee__c ).Max_DEV_Score__c =0;
                    }
            }

            if(!parentMap.isEmpty()){
                Database.update(parentMap.Values());
            }
            
        }
    }
	

    public static void beforeDeleteUpdate(List<Employee__c> employeeList){
        Set<Id> parentId = new Set<Id>();
        
        for(Employee__c e : employeeList){
            if(e.Employee__c !=null){
                parentId.add(e.Employee__c);
            }
        }
        
        List<Employee__c> parentEmployee = [SELECT BA_Score__c,DEV_Score__c,Max_BA_Score__c,Max_DEV_Score__c,Sum_BA_Score__c,Sum_DEV_Score__c FROM Employee__c WHERE Id IN : parentId];
        
        for(Employee__c e : parentEmployee){
            e.Sum_BA_Score__c =0;
            e.Sum_DEV_Score__c=0;
            e.Max_BA_Score__c=0;
            e.Max_DEV_Score__c=0;
        }
        
        if(!parentEmployee.isEmpty()){
            Database.update(parentEmployee);
        }
        
        
        
    }   
    
    
    public static void beforeValidate(List<Employee__c> employeeList,Map<Id,Employee__c> oldEmployeeMap){
        //System.debug(employeeList.get(0).RecordType.Name);

        Id recordTypeBAId;
        Id recordTypeDevId;
        
        Set<Id> parentId = new Set<Id>();
        Set<Id> childId = new Set<Id>();
        for(Employee__c e : employeeList){
            childId.add(e.Id);
        }
        for(Employee__c e : employeeList){
            if(e.Employee__c != oldEmployeeMap.get(e.Id).Employee__c){
                if(e.Employee__c !=null){
                	parentId.add(e.Employee__c);
            	}
            }
            
        }
        
        /*
        String parentLoopId;
        Boolean test = true;
        for(Id id : parentId){
            parentLoopId = (String)id;
        }
        System.debug(parentLoopId);
        while(test){
            System.debug(1);
            Id id = (Id) parentLoopId;
            Employee__c e = [SELECT Id,Employee__r.Id  FROM Employee__c WHERE Id = :id ];
            if(e.Employee__r.Id !=null){
                System.debug('IN NULL');
                if(childId.contains(e.Employee__r.Id)){
                    System.debug('IN');
                   test = false;
                   Employee__c error = employeeList.get(0);
                   error.addError('No Recursion Please');
                    
                }
                parentLoopId=e.Employee__r.Id;
            }else{
                System.debug('Out');
                test=false;
                parentLoopId='0';
            }
        }
        */
        
        System.debug(parentId);
        if(!parentId.isEmpty()){
           List<AggregateResult> agList = [SELECT Count(Id),Employee__r.Id emp FROM Employee__c WHERE Employee__r.Id IN : parentId Group BY Employee__r.Id];
        	List<Employee__c> parentList = [SELECT RecordType.Name,RecordTypeId  FROM Employee__c WHERE Id IN : parentId];
        	Map<Id,Employee__c> parentMap = new Map<Id,Employee__c>();
        	for(Employee__c e : parentList){
            	if(recordTypeBAId!=null && e.RecordType.Name == 'BA'){
                	recordTypeBAId = e.RecordTypeId;
                	System.debug('BA---> '+ recordTypeBAId);
            	}else if (recordTypeDEVId !=null && e.RecordType.Name == 'Developer'){
                	recordTypeDEVId = e.RecordTypeId;
                	System.debug('DEv--> '+ recordTypeDEVId);
            	}
            
            parentMap.put(e.Id,e);
        } 
        
        
        
        
        
        for(Employee__c e : employeeList){
            if(e.Employee__c!=null){
                if(e.RecordTypeId == parentMap.get(e.Employee__c).RecordTypeId && parentMap.get(e.Employee__c).RecordType.Name !='BA' ){
                e.addError('Dev Cannot be a parent');
            	}
            }
            
        }
        
        
        Map<Id,Employee__c> employeeMapWithParentId = new Map<Id,Employee__c>();
        
        for(Employee__c e : employeeList){
            if(e.Employee__c !=null){
                employeeMapWithParentId.put(e.Employee__c,e);
            }
        }
        
        for(AggregateResult ag : agList){
            if(employeeMapWithParentId.containsKey((Id) ag.get('emp'))){
                employeeMapWithParentId.get((Id) ag.get('emp')).addError('Already a Child Present');
            }
        }
        }

    }
    
    
}