@isTest
public class VoiceAnnouncementTest {

    @IsTest
    static void testCreate() {
        Test.startTest();
        String phone;
        Voice_Announcement__c announcement = new Voice_Announcement__c();
        announcement.Filter__c = 'None';
        announcement.Prompt__c = 'TEST CREATE';
        announcement.Active__c = false;
        announcement.Is_Closed__c = false;
        announcement.Start_Time__c = System.now();
        announcement.End_Time__c = System.now();
        insert announcement;
        delete announcement;
        Test.stopTest();
    }
   
}