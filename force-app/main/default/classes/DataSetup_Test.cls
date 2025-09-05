@isTest
public class DataSetup_Test{
	static Map<String, sObject> sObjectRecMap = new Map<String, sObject>();
	static Set<String> sObjectInsSet = new Set<String>(); 
 	public static String StringTestDataMethod(){ 
		String StringVar = 'ABCDE';
		return StringVar; 
	} 
 	public static Integer IntegerTestDataMethod(){ 
		Integer IntegerVar = 12345;
		return IntegerVar; 
	} 
 	public static Boolean BooleanTestDataMethod(){ 
		Boolean BooleanVar = TRUE;
		return BooleanVar; 
	} 
 	public static Schema.SObjectField SObjectFieldTestDataMethod(){ 
		return null; 
	} 
 	public static SObject SObjectTestDataMethod(){ 
		return null; 
	} 
 	public static List<sObject> StudentcTestDataMethod(Integer count, String recordType){ 
		Id recordTypeId = Schema.SObjectType.Student__c.getRecordTypeInfosByName().get(recordType).getRecordTypeId();
		List<Student__c> StudentcList = new List<Student__c>();
		for(Integer i=0;i<count;i++) {
		Student__c StudentcVar = new Student__c();
		StudentcVar.Subject2__c = 60;
		StudentcVar.Subject1__c = 78;
		StudentcVar.Subject3__c = 45;
		StudentcVar.Result__c = null;
		StudentcVar.Name = 'ABCD';
		StudentcList.add(StudentcVar);
		}
		return StudentcList;
		}
	public static List<sObject> createTestData(string objectName, Integer count, String recordType){
		if('Student__c'.equalsIgnoreCase(objectName)){
			return StudentcTestDataMethod(count, recordType);
		}
		return null;
	}
}