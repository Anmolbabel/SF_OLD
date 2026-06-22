public class TestForApexBasic {
	public static List<Integer> rotateClockwise(List<Integer> inputList, Integer positions){
        List<Integer> result = inputList.clone();
        for(Integer i =0;i<positions;i++){
            Integer temp = result.get(result.size()-1);
            result.remove(result.size()-1);
            result.add(0,temp);
        }  
        System.debug(result);
        return result;
    }
    
    public static List<Integer> rotateAntiClockwise(List<Integer> inputList, Integer positions){
        if(inputList.isEmpty()){
            return inputList;
        }
        List<Integer> result = inputList.clone();
        Integer size = result.size();
        for(Integer i =0;i<positions;i++){
            Integer temp = result.get(0);
            result.remove(0);
            result.add(size-1,temp);
        }   
        return result;
    }
}