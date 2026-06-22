/**
 * @description     Class For Apex Basic Assignment - Stores All Methods to solve Apex Basic Assginment Questions
 * @author          Anmol Babel
 */
public class ApexBasicsAssignment {
     /**
     * @description Basic Q1 . To Check For Palindrome.
     * @author Anmol Babel
     * @return Boolean It is returning True if String is Palindrome and false Otherwise.
     * @param  str Indicating the Input String.

     */

    public static Boolean isPalindrome(String str){
        String a= str.reverse();
        if(a==str){
            return true;
        }
        else{
            return false;
        }
    }

    /**
     * @description Basic Q2 . To Calc Sum of Digits of an Integer.
     * @author Anmol Babel
     * @return Integer It is returning the sum of digits of Integer.
     * @param  num It is indicating the input integer.
     */
    public static Integer sumOfDigits(Integer num){
        Integer sum =0;
        Integer copy = num;
        while(copy>0){
            Integer temp = Math.mod(copy,10);
            sum += temp;
            copy /=10;
        }
        return sum;
    }
    /**
     * @description Basic Q3 To reverse a List.
     * @author Anmol Babel
     * @return List<Integer> It is returning the reversed list.
     * @param  inputList Indicating the Input List.
     */
    public static List<Integer> reverseList(List<Integer> inputList){
        List<Integer> reversedList = new List<Integer>();
        for(Integer i = inputList.size()-1;i>=0;i--){
            reversedList.add(inputList.get(i));
        }
        return reversedList;
    }

    /**
     * @description Basic Q4. To Put 2d list items to a Map.
     * @author Anmol Babel
     * @return Map<Integer, List<Integer>>  It is returning a Map which is contaning the values of a 2D List.
     * @param  inputList Indicating the Input 2D List.
     * 
     */
    public static Map<Integer, List<Integer>> map2DList(List<List<Integer>> inputList){
        Map<Integer, List<Integer>> m1 = new Map<Integer, List<Integer>>();
        Integer count =0;
        for(List<Integer> l1 : inputList){
            List<Integer> l2 = new List<Integer>();
            for(Integer a : l1){
                if(!l2.contains(a)){
                    l2.add(a);
                }
            }
            m1.put(count,l2);
            count++;
        }
        return m1;
    }
    /**
     * @description Intermediate Q1. To remove duplicates and sort every list in a 2D list.
     * @author Anmol Babel
     * @return List<List<String>  It is returning a 2D list in which every list is sorted and doesnt contain any duplicates.
     * @param  inputList Indicating the Input 2D List.
     * 
     */
    public static List<List<String>> removeDuplicatesAndSort(List<List<String>> inputList){
        for(List<String> l1 : inputList){

            for(Integer i=0;i<l1.size();i++){
                String a = l1.get(i);
                l1.remove(i);
                if(!l1.contains(a)){
                    l1.add(i,a);
                }
            }
            l1.sort();
        }
        return inputList;
    }
    /**
     * @description Intermediate Q2a. To return a list which is rotated clockwise.
     * @author Anmol Babel
     * @return List<Integer>  It is returning a list which is rotated clockwise.
     * @param  inputList Indicating the Input List.
     * @param  positions Indicating the Number of Positions to Rotate the List.
     */
    public static List<Integer> rotateClockwise(List<Integer> inputList, Integer positions){
        if(inputList.isEmpty()){
            return inputList;
        }
        List<Integer> result = inputList.clone();
        Integer size = result.size();
        for(Integer i =0;i<positions;i++){
            Integer temp = result.get(size-1);
            result.remove(size-1);
            result.add(0,temp);
        }   
        return result;
    }

     /**
     * @description Intermediate Q2b. To get a list which is rotated anticlockwise.
     * @author Anmol Babel
     * @return List<Integer>  It is returning a list which is rotated anticlockwise.
     * @param  inputList Indicating the Input List.
     * @param  positions Indicating the Number of Positions to Rotate the List.
     */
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

    /**
     * @description Intermediate Q3. To find the leaders in the list.
     * @author Anmol Babel
     * @return List<Integer>  It is returning a list which contains all leaders.
     * @param  inputList Indicating the Input List.
     */
    public static List<Integer> findLeaders(List<Integer> inputList){
        Boolean check = true;
        List<Integer> l1 = new List<Integer>();
        for(Integer i=0;i<inputList.size();i++){
            for(Integer j=i+1;j<inputList.size();j++){
                if(inputList.get(i)<inputList.get(j)){
                    check = false;
                }
            }
            if(check){
                l1.add(inputList.get(i));
            }else{
                check=true;
            }
        }
        return l1;
        
    }

}