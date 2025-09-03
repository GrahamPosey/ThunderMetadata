public class VoiceAnnouncement {

    private VoiceAnnouncement() { }

    private static String ANNOUNCEMENT_TABLE = 'AWSSCV_Announcement';
    private static DynamoDBAPI API = DynamoDBAPI.getInstance();

    @future(callout=true)
    public static void insertAnnouncement(String name, String filter, String prompt, Boolean active, DateTime startTime, DateTime endTime, Boolean isClosed) {
        Map<String, Object> data = new Map<String, Object> {
            'Name' => new Map<String, String> {
                'S' => String.join(name.split(' '), '-')
            },
            'Filter' => new Map<String, String> {
                'NULL' => 'true'
            },
            'Prompt' => new Map<String, String> {
                'S' => prompt 
            },
            'Active' => new Map<String, String> {
                'N' => String.valueOf(active ? 1 : 0)
            },
            'Closed' => new Map<String, String> {
                'BOOL' => String.valueOf(isClosed)
            },
            'StartTime' => new Map<String, String> {
                'NULL' => 'true'
            },
            'EndTime' => new Map<String, String> {
                'NULL' => 'true'
            }
        };
		if (filter != null) data.put('Filter', new Map<String, String> { 'S' => filter });
        if (startTime != null) data.put('StartTime', new Map<String, String> { 'S' => jsDate(startTime) });
        if (endTime != null) data.put('EndTime', new Map<String, String> { 'S' => jsDate(endTime) });
        API.putItem(ANNOUNCEMENT_TABLE, data);
    }
    
    @future(callout=true)
    public static void deleteAnnouncement(String name) {
        API.deleteItem(ANNOUNCEMENT_TABLE, 
            new Map<String, Object> {
                'Name' => new Map<String, String> {
                    'S' => String.join(name.split(' '), '-')
                }
            }
        );
    }

    private static String jsdate(DateTime d) {
        // YYYY-MM-DDTHH:mm:ss.sssZ
        return d.formatGmt('yyyy-MM-dd') + 'T' + d.formatGmt('HH:mm:ss.SSSZ');
    }
    
}