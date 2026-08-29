public class MixedDmlExampleForce {

    public static void throwMixedDml() {

        // Get a platform license profile
        Profile p = [
            SELECT Id 
            FROM Profile 
            WHERE UserLicense.Name = 'Salesforce Platform' 
            LIMIT 1
        ];

        // Create a user (setup object)
        User u = new User(
            FirstName = 'Mixed',
            LastName = 'DmlUser',
            Alias = 'mixdml',
            Email = 'mixdml+' + System.currentTimeMillis() + '@test.com',
            Username = 'mixdml+' + System.currentTimeMillis() + '@test.com',
            CommunityNickname = 'mixdmlNick',
            TimeZoneSidKey = 'Asia/Kolkata',
            LocaleSidKey = 'en_US',
            EmailEncodingKey = 'UTF-8',
            LanguageLocaleKey = 'en_US',
            ProfileId = p.Id
        );
        insert u;   // SETUP DML #1

        // Create Permission Set Assignment (setup object)
        PermissionSet ps = [
            SELECT Id 
            FROM PermissionSet 
            WHERE Name = 'new'            // use any existing PS
            LIMIT 1
        ];

        PermissionSetAssignment psa = new PermissionSetAssignment(
            AssigneeId = u.Id,
            PermissionSetId = ps.Id
        );
        insert psa; // SETUP DML #2 (this guarantees mixed DML)

        // Non-setup DML
        Account a = new Account(Name = 'TriggerMixedDML');
        insert a; // WILL TRIGGER MIXED DML EXCEPTION
    }
}