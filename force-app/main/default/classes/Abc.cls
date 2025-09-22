public class Abc {
/*
public class AssignLeveleOfApproverHelper {
    public static void processApprovers(List<Contract> contracts) {
        // Step 1: Fetch all approver IDs for required groups in one query
        List<String> groupNames = new List<String>{
            'HPS_LPA_L1_Approvers', 
            'HPS_LPA_L2_Approvers', 
            'HPS_LPA_L3_Approvers', 
            'HPS_LPA_L4_Approvers', 
            'HPS_LPA_L5_Approvers'
        };
        Map<String, Map<Integer, Id>> approverGroups = getAllApproverNames.getMultiplePublicGroups(groupNames);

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
                contract.Level_5_Approver__c = approverGroups.get('


*/
    
    /*
public static Map<String, Map<Integer, Id>> getMultiplePublicGroups(List<String> groupNames) {
        Map<String, Map<Integer, Id>> groupApproversMap = new Map<String, Map<Integer, Id>>();
        
        // Query all groups at once
        Map<String, Id> groupNameToIdMap = new Map<String, Id>();
        for (Group group : [SELECT Id, DeveloperName FROM Group WHERE DeveloperName IN :groupNames]) {
            groupNameToIdMap.put(group.DeveloperName, group.Id);
        }
        
        // Query all group members for the fetched groups
        List<GroupMember> groupMembers = [
            SELECT Group.DeveloperName, UserOrGroupId 
            FROM GroupMember 
            WHERE GroupId IN :groupNameToIdMap.values()
        ];
        
        // Create a map of Group DeveloperName to a Map of index -> UserId
        Map<String, List<Id>> groupToUserIds = new Map<String, List<Id>>();
        for (GroupMember gm : groupMembers) {
            String groupName = groupNameToIdMap.keySet().findKey(gm.GroupId);
            if (!groupToUserIds.containsKey(groupName)) {
                groupToUserIds.put(groupName, new List<Id>());
            }
            groupToUserIds.get(groupName).add(gm.UserOrGroupId);
        }
        
        // Convert each group's user list to an indexed map
        for (String groupName : groupToUserIds.keySet()) {
            Map<Integer, Id> userIndexMap = new Map<Integer, Id>();
            Integer index = 1;
            for (Id userId : groupToUserIds.get(groupName)) {
                userIndexMap.put(index++, userId);
            }
            groupApproversMap.put(groupName, userIndexMap);
        }

        return groupApproversMap;
    }
*/
}