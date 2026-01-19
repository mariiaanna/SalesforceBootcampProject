trigger RTAStudentTrigger on Student__c (before insert) {
    for (Student__c student : Trigger.new) {
        if (String.isBlank(student.Comment__c)) {
            student.Comment__c = 'Done';
        } 
    }
}