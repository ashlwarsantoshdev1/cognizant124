public class Demo {
/*
System.LimitException: Too many SOQL queries: 101

Class.AssignLeveleOfApproverHelper.processApprovers: line 25, column 1
Trigger.AssignLeveleOfApprover: line 3, column 1
-------------------------------
trigger AssignLeveleOfApprover on Contract (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        AssignLeveleOfApproverHelper.processApprovers(Trigger.new);
    }
}

=====================================
public class AssignLeveleOfApproverHelper {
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
================================
public class AssignLeveleOfApproverHelper {
    // Static cache to store queried group members
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();

    public static void processApprovers(List<Contract> contracts) {
        if (contracts.isEmpty()) {
            return; // Exit early for empty list
        }

        // Step 1: Fetch all required group members once
        List<String> groupNames = new List<String>{
            'HPS_LPA_L1_Approvers',
            'HPS_LPA_L2_Approvers',
            'HPS_LPA_L3_Approvers',
            'HPS_LPA_L4_Approvers',
            'HPS_LPA_L5_Approvers'
        };
        Map<String, Map<Integer, Id>> approverGroups = getUsersFromMultiplePublicGroups(groupNames);

        // Step 2: Collect unique RecordType IDs from all contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : contracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Step 3: Query RecordType Names in bulk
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

        // Step 4: Process all Contracts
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
                contract.Level_2_Approver__c = approverGroups.get('HPS_LPA_L2_Approvers').get(1);
                contract.Level_3_Approver__c = null;
                contract.Level_4_Approver__c = null;
            }
            when 'Gold' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('HPS_LPA_L2_Approvers').get(1);
                contract.Level_3_Approver__c = approverGroups.get('HPS_LPA_L3_Approvers').get(1);
                contract.Level_4_Approver__c = null;
            }
            when 'Platinum' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('HPS_LPA_L2_Approvers').get(1);
                contract.Level_3_Approver__c = approverGroups.get('HPS_LPA_L3_Approvers').get(1);
                contract.Level_4_Approver__c = approverGroups.get('HPS_LPA_L4_Approvers').get(1);
            }
        }
    }

    private static void assignApproversForMPA(Contract contract, Map<String, Map<Integer, Id>> approverGroups) {
        switch on contract.Tier__c {
            when 'Basic' {
                contract.Level_1_Approver__c = approverGroups.get('HPS_LPA_L1_Approvers').get(1);
                contract.Level_2_Approver__c = null;
                contract.Level_3_Approver__c = null;
                contract.Level_4_Approver__c = null;
                contract.Level_5_Approver__c = null;
            }
            when 'Silver' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('HPS_LPA_L2_Approvers').get(1);
                contract.Level_3_Approver__c = approverGroups.get('HPS_LPA_L3_Approvers').get(1);
                contract.Level_4_Approver__c = null;
                contract.Level_5_Approver__c = null;
            }
            when 'Gold' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('HPS_LPA_L2_Approvers').get(1);
                contract.Level_3_Approver__c = approverGroups.get('HPS_LPA_L3_Approvers').get(1);
                contract.Level_4_Approver__c = approverGroups.get('HPS_LPA_L4_Approvers').get(1);
                contract.Level_5_Approver__c = null;
            }
            when 'Platinum' {
                contract.Level_1_Approver__c = null;
                contract.Level_2_Approver__c = approverGroups.get('HPS_LPA_L2_Approvers').get(1);
                contract.Level_3_Approver__c = approverGroups.get('HPS_LPA_L3_Approvers').get(1);
                contract.Level_4_Approver__c = approverGroups.get('HPS_LPA_L4_Approvers').get(1);
                contract.Level_5_Approver__c = approverGroups.get('HPS_LPA_L5_Approvers').get(1);
            }
        }
    }

    public static Map<String, Map<Integer, Id>> getUsersFromMultiplePublicGroups(List<String> groupNames) {
        if (!groupUserCache.isEmpty()) {
            return groupUserCache;
        }

        // Query all groups in a single SOQL query
        List<Group> groups = [
            SELECT Id, DeveloperName
            FROM Group
            WHERE DeveloperName IN :groupNames
        ];

        Map<Id, String> groupIdToNameMap = new Map<Id, String>();
        for (Group group : groups) {
            groupIdToNameMap.put(group.Id, group.DeveloperName);
        }

        List<GroupMember> groupMembers = [
            SELECT GroupId, UserOrGroupId
            FROM GroupMember
            WHERE GroupId IN :groupIdToNameMap.keySet()
        ];

        // Organize users by group
        Map<String, Map<Integer, Id>> result = new Map<String, Map<Integer, Id>>();
        for (String groupName : groupNames) {
            result.put(groupName, new Map<Integer, Id>());
        }

        Integer count = 1;
        for (GroupMember gm : groupMembers) {
            String groupName = groupIdToNameMap.get(gm.GroupId);
            if (result.containsKey(groupName)) {
                result.get(groupName).put(count++, gm.UserOrGroupId);
            }
        }

        // Cache the results
        groupUserCache = result;

        return result;
    }
}



public class AssignLeveleOfApproverHelper {private static Map<Id, String> recordTypeCache = new Map<Id, String>();
    

    public static void processApprovers(List<Contract> contracts) {
        // Collect unique RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : contracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Query and cache RecordType names if not already cached
        if (!recordTypeIds.isEmpty()) {
            populateRecordTypeCache(recordTypeIds);
        }

        // Use the cached RecordType names
        for (Contract contract : contracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);
            if (recordTypeName == 'LPA Contract') {
                assignApproversForLPA(contract);
            } else if (recordTypeName == 'MPA Contract') {
                assignApproversForMPA(contract);
            }
        }
    }

    private static void populateRecordTypeCache(Set<Id> recordTypeIds) {
        // Fetch only the RecordTypes not already in cache
        Set<Id> missingIds = new Set<Id>();
        for (Id id : recordTypeIds) {
            if (!recordTypeCache.containsKey(id)) {
                missingIds.add(id);
            }
        }

        if (!missingIds.isEmpty()) {
            for (RecordType rt : [
                SELECT Id, Name
                FROM RecordType
                WHERE Id IN :missingIds
            ]) {
                recordTypeCache.put(rt.Id, rt.Name);
            }
        }
    }

    private static void assignApproversForLPA(Contract contract) {
        // Your LPA logic
    }

    private static void assignApproversForMPA(Contract contract) {
        // Your MPA logic
    }
}

=====================================
*/
}