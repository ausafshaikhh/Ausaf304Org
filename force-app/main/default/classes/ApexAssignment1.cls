public class ApexAssignment1 {
  
    public static void method(Integer marks){
        if(marks>=90){
            System.debug('Grade A');
        }
        else if(marks>=60 && marks<90){
            System.debug('Grade B');
        }
        else if(marks>=40 && marks<60){
            System.debug('Grade C');
        }
    }
}