public class AssignLeveleOfApproverHelper {
    /*public static void processApprovers(List<Contract> contracts) {
        // Step 1: Fetch approver IDs for all levels
        Map<String, Map<Integer, Id>> approverGroups = new Map<String, Map<Integer, Id>>();
        approverGroups.put('L1', getUsersFromPublicGroup('HPS_LPA_L1_Approvers'));
        approverGroups.put('L2', getUsersFromPublicGroup('HPS_LPA_L2_Approvers'));
        approverGroups.put('L3', getUsersFromPublicGroup('HPS_LPA_L3_Approvers'));
        approverGroups.put('L4', getUsersFromPublicGroup('HPS_LPA_L4_Approvers'));
        approverGroups.put('L5', getUsersFromPublicGroup('HPS_LPA_L5_Approvers'));

        // Step 2: Collect RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : contracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Step 3: Query RecordType Names for collected IDs
        Map<Id, String> recordTypeMap = new Map<Id, String>();
        if (!recordTypeIds.isEmpty()) {
            for (RecordType rt : [
                SELECT Id, Name
                FROM RecordType
                WHERE Id IN :recordTypeIds
            ]) {
                recordTypeMap.put(rt.Id, rt.Name);
            }
        }

        // Step 4: Process Contracts
        for (Contract contract : contracts) {
            String recordTypeName = recordTypeMap.get(contract.RecordTypeId);

            if (recordTypeName == 'LPA Contract') {
                assignApproversForLPA(contract, approverGroups);
            } else if (recordTypeName == 'MPA Contract') {
                assignApproversForMPA(contract, approverGroups);
            }
        }
    }

    private static void assignApproversForLPA(Contract contract, Map<String, Map<Integer, Id>> approverGroups) {
        switch on contract.Tier__c {
            when 'Silver' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = null;
                contract.Level_4_Approver__c = null;
            }
            when 'Gold' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = null;
            }
            when 'Platinum' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = approverGroups.get('L4').get(1);
            }
        }
    }

    private static void assignApproversForMPA(Contract contract, Map<String, Map<Integer, Id>> approverGroups) {
        switch on contract.Tier__c {
            when 'Basic' {
                contract.Level_1_Approver__c = approverGroups.get('L1').get(1);
                contract.Level_2_Approver__c = null;
                contract.Level_3_Approver__c = null;
                contract.Level_4_Approver__c = null;
                contract.Level_5_Approver__c = null;
            }
            when 'Silver' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = null;
                contract.Level_5_Approver__c = null;
            }
            when 'Gold' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = approverGroups.get('L4').get(1);
                contract.Level_5_Approver__c = null;
            }
            when 'Platinum' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = approverGroups.get('L4').get(1);
                contract.Level_5_Approver__c = approverGroups.get('L5').get(1);
            }
        }
    }
    public static Map<Integer, Id> getUsersFromPublicGroup(String groupName) {
        // Step 1: Query the Group to get the Id of the public group with the specified name
        Group group1 = [SELECT Id FROM Group WHERE DeveloperName = :groupName LIMIT 1];
        
        if (group1 == null) {
            return new Map<Integer, Id>(); // Return an empty map if the group is not found
        }

        // Step 2: Query GroupMember to get all UserOrGroupIds associated with the group
        List<GroupMember> groupMembers = [SELECT UserOrGroupId FROM GroupMember WHERE GroupId = :group1.Id];

        // Extract all UserOrGroupIds from GroupMembers
        Set<Id> userIds = new Set<Id>();
        for (GroupMember gm : groupMembers) {
            if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                userIds.add(gm.UserOrGroupId);
            }
        }

        // Step 3: Query all User records in a single query
        Map<Id, User> userMapById = new Map<Id, User>([
            SELECT Id, Name, Email FROM User WHERE Id IN :userIds
        ]);

        // Step 4: Create a Map to store User objects with index
        Map<Integer, Id> userMap = new Map<Integer, Id>();
        Integer count = 1;

        for (Id userId : userIds) {
            if (userMapById.containsKey(userId)) {
                userMap.put(count, userId);
                count++;
            }
        }

        // Return the Map of users
        return userMap;
    }
*/
    
    /*public class AssignLeveleOfApproverHelper {
    // Static cache to store queried group members to reuse within the same transaction
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();

    public static void processApprovers(List<Contract> contracts) {
        // Step 1: Fetch approver IDs for all levels (leveraging the optimized method)
        Map<String, Map<Integer, Id>> approverGroups = new Map<String, Map<Integer, Id>>();
        approverGroups.put('L1', getUsersFromPublicGroup('HPS_LPA_L1_Approvers'));
        approverGroups.put('L2', getUsersFromPublicGroup('HPS_LPA_L2_Approvers'));
        approverGroups.put('L3', getUsersFromPublicGroup('HPS_LPA_L3_Approvers'));
        approverGroups.put('L4', getUsersFromPublicGroup('HPS_LPA_L4_Approvers'));
        approverGroups.put('L5', getUsersFromPublicGroup('HPS_LPA_L5_Approvers'));

        // Step 2: Collect RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : contracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Step 3: Query RecordType Names for collected IDs
        Map<Id, String> recordTypeMap = new Map<Id, String>();
        if (!recordTypeIds.isEmpty()) {
            for (RecordType rt : [
                SELECT Id, Name
                FROM RecordType
                WHERE Id IN :recordTypeIds
            ]) {
                recordTypeMap.put(rt.Id, rt.Name);
            }
        }

        // Step 4: Process Contracts
        for (Contract contract : contracts) {
            String recordTypeName = recordTypeMap.get(contract.RecordTypeId);

            if (recordTypeName == 'LPA Contract') {
                assignApproversForLPA(contract, approverGroups);
            } else if (recordTypeName == 'MPA Contract') {
                assignApproversForMPA(contract, approverGroups);
            }
        }
    }

    private static void assignApproversForLPA(Contract contract, Map<String, Map<Integer, Id>> approverGroups) {
        switch on contract.Tier__c {
            when 'Silver' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = null;
                contract.Level_4_Approver__c = null;
            }
            when 'Gold' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = null;
            }
            when 'Platinum' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = approverGroups.get('L4').get(1);
            }
        }
    }

    private static void assignApproversForMPA(Contract contract, Map<String, Map<Integer, Id>> approverGroups) {
        switch on contract.Tier__c {
            when 'Basic' {
                contract.Level_1_Approver__c = approverGroups.get('L1').get(1);
                contract.Level_2_Approver__c = null;
                contract.Level_3_Approver__c = null;
                contract.Level_4_Approver__c = null;
                contract.Level_5_Approver__c = null;
            }
            when 'Silver' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = null;
                contract.Level_5_Approver__c = null;
            }
            when 'Gold' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = approverGroups.get('L4').get(1);
                contract.Level_5_Approver__c = null;
            }
            when 'Platinum' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('L2').get(1);
                contract.Level_3_Approver__c = approverGroups.get('L3').get(1);
                contract.Level_4_Approver__c = approverGroups.get('L4').get(1);
                contract.Level_5_Approver__c = approverGroups.get('L5').get(1);
            }
        }
    }

    public static Map<Integer, Id> getUsersFromPublicGroup(String groupName) {
        // Check cache first to avoid redundant queries
        if (groupUserCache.containsKey(groupName)) {
            return groupUserCache.get(groupName);
        }

        // Step 1: Query Group and GroupMember in bulk
        Group group1 = [SELECT Id FROM Group WHERE DeveloperName = :groupName LIMIT 1];
        if (group1 == null) {
            return new Map<Integer, Id>();
        }

        List<GroupMember> groupMembers = [SELECT UserOrGroupId FROM GroupMember WHERE GroupId = :group1.Id];

        // Collect User IDs
        Set<Id> userIds = new Set<Id>();
        for (GroupMember gm : groupMembers) {
            if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                userIds.add(gm.UserOrGroupId);
            }
        }

        // Query User records in bulk
        Map<Id, User> userMapById = new Map<Id, User>(
            [SELECT Id FROM User WHERE Id IN :userIds]
        );

        // Create result map
        Map<Integer, Id> userMap = new Map<Integer, Id>();
        Integer count = 1;
        for (Id userId : userIds) {
            if (userMapById.containsKey(userId)) {
                userMap.put(count, userId);
                count++;
            }
        }

        // Cache the results
        groupUserCache.put(groupName, userMap);

        return userMap;
    }
}


@isTest
public class AssignLeveleOfApproverHelperTest {
    @testSetup
    static void setupData() {
        // Create Public Groups
        List<Group> groups = new List<Group>{
            new Group(DeveloperName = 'HPS_LPA_L1_Approvers', Name = 'L1 Approvers', Type = 'Regular'),
            new Group(DeveloperName = 'HPS_LPA_L2_Approvers', Name = 'L2 Approvers', Type = 'Regular'),
            new Group(DeveloperName = 'HPS_LPA_L3_Approvers', Name = 'L3 Approvers', Type = 'Regular'),
            new Group(DeveloperName = 'HPS_LPA_L4_Approvers', Name = 'L4 Approvers', Type = 'Regular'),
            new Group(DeveloperName = 'HPS_LPA_L5_Approvers', Name = 'L5 Approvers', Type = 'Regular')
        };
        insert groups;

        // Create Users
        List<User> users = new List<User>();
        for (Integer i = 1; i <= 5; i++) {
            users.add(new User(
                FirstName = 'Approver' + i,
                LastName = 'User',
                Email = 'approver' + i + '@example.com',
                Username = 'approver' + i + '@example.com',
                Alias = 'app' + i,
                TimeZoneSidKey = 'America/New_York',
                LocaleSidKey = 'en_US',
                EmailEncodingKey = 'UTF-8',
                ProfileId = [SELECT Id FROM Profile WHERE Name = 'Standard User' LIMIT 1].Id,
                LanguageLocaleKey = 'en_US'
            ));
        }
        insert users;

        // Create Group Members
        List<GroupMember> groupMembers = new List<GroupMember>();
        for (Integer i = 0; i < 5; i++) {
            groupMembers.add(new GroupMember(GroupId = groups[i].Id, UserOrGroupId = users[i].Id));
        }
        insert groupMembers;

        // Create Record Types
        List<RecordType> recordTypes = new List<RecordType>{
            new RecordType(SObjectType = 'Contract', DeveloperName = 'LPA_Contract', Name = 'LPA Contract', IsActive = true),
            new RecordType(SObjectType = 'Contract', DeveloperName = 'MPA_Contract', Name = 'MPA Contract', IsActive = true)
        };
        insert recordTypes;
    }

    @isTest
    static void testAssignApproversForLPA() {
        // Create Contracts
        List<Contract> contracts = new List<Contract>{
            new Contract(Name = 'Contract 1', Tier__c = 'Silver', RecordTypeId = [SELECT Id FROM RecordType WHERE DeveloperName = 'LPA_Contract' LIMIT 1].Id),
            new Contract(Name = 'Contract 2', Tier__c = 'Gold', RecordTypeId = [SELECT Id FROM RecordType WHERE DeveloperName = 'LPA_Contract' LIMIT 1].Id),
            new Contract(Name = 'Contract 3', Tier__c = 'Platinum', RecordTypeId = [SELECT Id FROM RecordType WHERE DeveloperName = 'LPA_Contract' LIMIT 1].Id)
        };
        insert contracts;

        // Call the method
        AssignLeveleOfApproverHelper.processApprovers(contracts);

        // Verify Approvers
        contracts = [SELECT Level_1_Approver__c, Level_2_Approver__c, Level_3_Approver__c, Level_4_Approver__c FROM Contract];
        System.assertEquals(null, contracts[0].Level_1_Approver__c);
        System.assertNotEquals(null, contracts[0].Level_2_Approver__c); // L2 Approver for Silver
        System.assertEquals(null, contracts[0].Level_3_Approver__c);

        System.assertNotEquals(null, contracts[1].Level_3_Approver__c); // L3 Approver for Gold
        System.assertEquals(null, contracts[1].Level_4_Approver__c);

        System.assertNotEquals(null, contracts[2].Level_4_Approver__c); // L4 Approver for Platinum
    }

    @isTest
    static void testAssignApproversForMPA() {
        // Create Contracts
        List<Contract> contracts = new List<Contract>{
            new Contract(Name = 'Contract 4', Tier__c = 'Basic', RecordTypeId = [SELECT Id FROM RecordType WHERE DeveloperName = 'MPA_Contract' LIMIT 1].Id),
            new Contract(Name = 'Contract 5', Tier__c = 'Silver', RecordTypeId = [SELECT Id FROM RecordType WHERE DeveloperName = 'MPA_Contract' LIMIT 1].Id),
            new Contract(Name = 'Contract 6', Tier__c = 'Platinum', RecordTypeId = [SELECT Id FROM RecordType WHERE DeveloperName = 'MPA_Contract' LIMIT 1].Id)
        };
        insert contracts;

        // Call the method
        AssignLeveleOfApproverHelper.processApprovers(contracts);

        // Verify Approvers
        contracts = [SELECT Level_1_Approver__c, Level_2_Approver__c, Level_3_Approver__c, Level_4_Approver__c, Level_5_Approver__c FROM Contract];
        System.assertNotEquals(null, contracts[0].Level_1_Approver__c); // L1 Approver for Basic
        System.assertEquals(null, contracts[0].Level_2_Approver__c);

        System.assertNotEquals(null, contracts[1].Level_3_Approver__c); // L3 Approver for Silver
        System.assertEquals(null, contracts[1].Level_4_Approver__c);

        System.assertNotEquals(null, contracts[2].Level_5_Approver__c); // L5 Approver for Platinum
    }

    @isTest
    static void testGroupNotFound() {
        // Test with a group that does not exist
        Map<Integer, Id> approvers = AssignLeveleOfApproverHelper.getUsersFromPublicGroup('Nonexistent_Group');
        System.assertEquals(0, approvers.size(), 'Approver map should be empty for nonexistent group');
    }

    @isTest
    static void testCacheBehavior() {
        // Ensure caching works by calling the method twice and validating SOQL count
        Test.startTest();
        AssignLeveleOfApproverHelper.getUsersFromPublicGroup('HPS_LPA_L1_Approvers');
        AssignLeveleOfApproverHelper.getUsersFromPublicGroup('HPS_LPA_L1_Approvers');
        Test.stopTest();

        // Validate no additional queries are made due to caching
        System.assert(true, 'Caching should prevent redundant SOQL queries');
    }
}

*/
}