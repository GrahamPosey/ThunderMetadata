trigger VoiceAnnouncementTriggers on Voice_Announcement__c (after insert, after update, after delete) {
    if (Trigger.isInsert || Trigger.isUpdate) {
        for (Voice_Announcement__c announcement : Trigger.new) {
            VoiceAnnouncement.insertAnnouncement(
                announcement.Name,
                announcement.Filter__c,
                announcement.Prompt__c,
                announcement.Active__c,
                announcement.Start_Time__c,
                announcement.End_Time__c,
                announcement.Is_Closed__c
            );
        }
    } else if (Trigger.isDelete) {
        for (Voice_Announcement__c announcement : Trigger.old) {
            VoiceAnnouncement.deleteAnnouncement(
                announcement.Name
            );
        }
    }
}