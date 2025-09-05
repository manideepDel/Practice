public with sharing class StudentResult {
    public static void StudentResult() {
        List<Student__c> studentRecords = [Select Id,Name,Result__c,Average__c from Student__c where Result__c = null];
        if(studentRecords != null && !studentRecords.isEmpty()){
            for(Student__c stdRec:studentRecords){
                if(stdRec.Average__c >= 45){
                    stdRec.Result__c = 'Pass';
                }else{
                    stdRec.Result__c = 'Fail';
                }

            }
            update studentRecords ;

        }

    }
}