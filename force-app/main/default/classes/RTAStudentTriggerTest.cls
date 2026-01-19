@isTest
private class RTAStudentTriggerTest {
    @isTest
    static void testStudentTrigger(){
        Student__c testStudent = new Student__c(
            Name = 'Test Student'
        );

        Test.startTest();
        insert testStudent;
        Test.stopTest();
        
        Student__c insertedStudent = [SELECT Comment__c FROM Student__c WHERE Id = :testStudent.Id];
        System.assert(insertedStudent.Comment__c == 'Done', 'Comment__c should be set to Done by the trigger');
    }
}