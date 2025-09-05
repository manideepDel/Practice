@isTest(seeAllData=false)
private class StudentResult_Test {

	@testsetup
	private static void setup(){
		Profile userProfile = [SELECT Id FROM Profile WHERE Name = 'System Administrator'];
			
		User usr = new User(Alias = 'systt', Email = 'adminuser@testorg.com',
			  EmailEncodingKey = 'UTF-8', LastName = 'Testing', LanguageLocaleKey = 'en_US',
			  LocaleSidKey = 'en_US', ProfileId = userProfile.Id,
			  TimeZoneSidKey = 'America/Los_Angeles', UserName = 'mehulcrm@tcs.com@test.com');
		insert usr;
					
		System.runAs(usr){
	}
	}

	@isTest 
	private static void test_StudentResult() {
		User usr = [select id from User limit 1];
		System.runAs(usr){
		insert DataSetup_Test.createTestData('Student__c',1,'Master');
		Test.startTest();
		StudentResult.StudentResult();
		Test.stopTest();
		}
	}

	}