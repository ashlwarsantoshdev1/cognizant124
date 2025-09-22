public class getAllApproverNames {

    
        public static Map<Id, User> getUsersFromPublicGroup(String groupName) {
            // Step 1: Query the Group to get the Id of the public group with the specified name
            Group group1 = [SELECT Id FROM Group WHERE DeveloperName = :groupName LIMIT 1];
            
            // Step 2: Query GroupMember to get all users associated with the group
            List<GroupMember> groupMembers = [SELECT UserOrGroupId FROM GroupMember WHERE GroupId = :group1.Id];
            
            // Step 3: Create a Map to store User objects
            Map<Id, User> userMap = new Map<Id, User>();
            
            // Step 4: Loop through the group members and get the User information
            for (GroupMember gm : groupMembers) {
                // Check if the UserOrGroupId is a User
                if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                    // Query the User object and store it in the Map
                    User user = [SELECT Id, Name, Email FROM User WHERE Id = :gm.UserOrGroupId];
                    userMap.put(user.Id, user);
                }
            }
            
            // Return the Map of users
            return userMap;
        }
    /*

// Step 1: Get all RecordType IDs from the triggering records
    Set<Id> recordTypeIds = new Set<Id>();
    for (MyCustomObject__c record : Trigger.new) {
        if (record.RecordTypeId != null) {
            recordTypeIds.add(record.RecordTypeId);
        }
    }

    // Step 2: Query RecordType object to get the Name for these RecordType IDs
    Map<Id, RecordType> recordTypeMap = new Map<Id, RecordType>(
        [SELECT Id, Name FROM RecordType WHERE Id IN :recordTypeIds]
    );

    // Step 3: Loop through the records and check if the Record Type Name is "ABC"
    for (MyCustomObject__c record : Trigger.new) {
        if (record.RecordTypeId != null && recordTypeMap.containsKey(record.RecordTypeId)) {
            String recordTypeName = recordTypeMap.get(record.RecordTypeId).Name;
            
            // Condition: If Record Type Name is "ABC"
            if (recordTypeName == 'ABC') {
                // Perform some logic here if the Record Type Name is "ABC"
                record.Some_Field__c = 'Triggered for Record Type ABC';
            }
        }
    }
*/
    /*
trigger AssignLeveleOfApprover on Contract (before insert,before update) {
    
    Map<Integer, Id> HPS_LPA_L1_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L1_Approvers');
	system.debug('HPS_LPA_L1_Approvers'+HPS_LPA_L1_Approvers);
    
    Map<Integer, Id> HPS_LPA_L2_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L2_Approvers');
	system.debug('HPS_LPA_L2_Approvers'+HPS_LPA_L1_Approvers);
    
    Map<Integer, Id> HPS_LPA_L3_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L3_Approvers');
	system.debug('HPS_LPA_L3_Approvers'+HPS_LPA_L1_Approvers);
    
    Map<Integer, Id> HPS_LPA_L4_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L4_Approvers');
	system.debug('HPS_LPA_L4_Approvers'+HPS_LPA_L1_Approvers);
    
    // Step 1: Get all RecordType IDs from the triggering records
    Set<Id> recordTypeIds = new Set<Id>();
    for (Contract record : Trigger.new) {
        if (record.RecordTypeId != null) {
            recordTypeIds.add(record.RecordTypeId);
        }
    }

    // Step 2: Query RecordType object to get the Name for these RecordType IDs
    Map<Id, RecordType> recordTypeMap = new Map<Id, RecordType>(
        [SELECT Id, Name FROM RecordType WHERE Id IN :recordTypeIds]
    );

    // Step 3: Loop through the records and check if the Record Type Name is "LPA Contract"
    if(trigger.isInsert || trigger.isUpdate){
        for (Contract record : Trigger.new) {
        if (record.RecordTypeId != null && recordTypeMap.containsKey(record.RecordTypeId)) {
            String recordTypeName = recordTypeMap.get(record.RecordTypeId).Name;
            
            // Condition: If Record Type Name is "ABC"
            if (recordTypeName == 'LPA Contract') {
                if(record.Tier__c == 'Silver'){
                    record.Level_1_Approver__c=null;
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=null;
                    record.Level_4_Approver__c=null;                    
                }  
                if(record.Tier__c == 'Gold'){
                    record.Level_1_Approver__c=null;
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=HPS_LPA_L3_Approvers.get(1);
                    record.Level_4_Approver__c=null;
                }  
                if(record.Tier__c == 'Platinum'){
                    record.Level_1_Approver__c=null;
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=HPS_LPA_L3_Approvers.get(1);
                    record.Level_4_Approver__c=HPS_LPA_L4_Approvers.get(1);
                }  
            }
        }
    }
    }
    
    
    
}
public class getAllApproverNames {

    
        public static Map<Integer, Id> getUsersFromPublicGroup(String groupName) {
            // Step 1: Query the Group to get the Id of the public group with the specified name
            Group group1 = [SELECT Id FROM Group WHERE DeveloperName = :groupName LIMIT 1];
            
            // Step 2: Query GroupMember to get all users associated with the group
            List<GroupMember> groupMembers = [SELECT UserOrGroupId FROM GroupMember WHERE GroupId = :group1.Id];
            
            // Step 3: Create a Map to store User objects
            Map<Integer, Id> userMap = new Map<Integer, Id>();
            
            // Step 4: Loop through the group members and get the User information
            Integer count=0;
            for (GroupMember gm : groupMembers) {
                // Check if the UserOrGroupId is a User
                if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                    // Query the User object and store it in the Map
                    User user = [SELECT Id, Name, Email FROM User WHERE Id = :gm.UserOrGroupId];
                    userMap.put(count+1, user.Id);
                }
            }
            
            // Return the Map of users
            return userMap;
        }
    
}


public class getAllApproverNames {

    
        public static Map<Integer, Id> getUsersFromPublicGroup(String groupName) {
            // Step 1: Query the Group to get the Id of the public group with the specified name
            Group group1 = [SELECT Id FROM Group WHERE DeveloperName = :groupName LIMIT 1];
            
            // Step 2: Query GroupMember to get all users associated with the group
            List<GroupMember> groupMembers = [SELECT UserOrGroupId FROM GroupMember WHERE GroupId = :group1.Id];
            
			//Map of             
            
            // Step 3: Create a Map to store User objects
            Map<Integer, Id> userMap = new Map<Integer, Id>();
            
            // Step 4: Loop through the group members and get the User information
            Integer count=0;
            for (GroupMember gm : groupMembers) {
                // Check if the UserOrGroupId is a User
                if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                    // Query the User object and store it in the Map
                    User user = [SELECT Id, Name, Email FROM User WHERE Id = :gm.UserOrGroupId];
                    userMap.put(count+1, user.Id);
                }
            }
            
            // Return the Map of users
            return userMap;
        }
    
}

///////////////////////
//
//
//
//
//
//
//
//
//
//
//
//
//
//
/
public class getAllApproverNames {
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
}


trigger AssignLeveleOfApprover on Contract (before insert,before update) {
    
    
     		Map<Integer, Id> HPS_LPA_L1_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L1_Approvers');
            system.debug('HPS_LPA_L1_Approvers'+HPS_LPA_L1_Approvers);
            
            Map<Integer, Id> HPS_LPA_L2_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L2_Approvers');
            system.debug('HPS_LPA_L2_Approvers'+HPS_LPA_L1_Approvers);
            
            Map<Integer, Id> HPS_LPA_L3_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L3_Approvers');
            system.debug('HPS_LPA_L3_Approvers'+HPS_LPA_L1_Approvers);
            
            Map<Integer, Id> HPS_LPA_L4_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L4_Approvers');
            system.debug('HPS_LPA_L4_Approvers'+HPS_LPA_L1_Approvers);
            
            Map<Integer, Id> HPS_LPA_L5_Approvers= getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L5_Approvers');
            system.debug('HPS_LPA_L5_Approvers'+HPS_LPA_L5_Approvers);
    
    // Step 1: Get all RecordType IDs from the triggering records
    Set<Id> recordTypeIds = new Set<Id>();
    for (Contract record : Trigger.new) {
        if (record.RecordTypeId != null) {
            recordTypeIds.add(record.RecordTypeId);
        }
    }

    // Step 2: Query RecordType object to get the Name for these RecordType IDs
    Map<Id, RecordType> recordTypeMap = new Map<Id, RecordType>(
        [SELECT Id, Name FROM RecordType WHERE Id IN :recordTypeIds]
    );

    // Step 3: Loop through the records and check if the Record Type Name is "LPA Contract"
    if(trigger.isInsert || trigger.isUpdate){
        for (Contract record : Trigger.new) {
        if (record.RecordTypeId != null && recordTypeMap.containsKey(record.RecordTypeId)) {
            String recordTypeName = recordTypeMap.get(record.RecordTypeId).Name;
          
            // Condition: If Record Type Name is "LPA"
            if (recordTypeName == 'LPA Contract') {              
                
                 
                if(record.Tier__c == 'Silver'){
                    record.Level_1_Approver__c=null;
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=null;
                    record.Level_4_Approver__c=null;                    
                }  
                if(record.Tier__c == 'Gold'){
                    record.Level_1_Approver__c=null;
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=HPS_LPA_L3_Approvers.get(1);
                    record.Level_4_Approver__c=null;
                }  
                if(record.Tier__c == 'Platinum'){
                    record.Level_1_Approver__c=null;
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=HPS_LPA_L3_Approvers.get(1);
                    record.Level_4_Approver__c=HPS_LPA_L4_Approvers.get(1);
                }  
            }
            
             // Condition: If Record Type Name is "MPA"
            if (recordTypeName == 'MPA Contract') {
                
                if(record.Tier__c == 'Basic'){
                    record.Level_1_Approver__c=HPS_LPA_L1_Approvers.get(1);                    
                    record.Level_2_Approver__c=null;
                    record.Level_3_Approver__c=null;                    
                    record.Level_4_Approver__c=null;
                    record.Level_5_Approver__c=null;                    
                    
                }  
                if(record.Tier__c == 'Silver'){
                    record.Level_1_Approver__c=null;                    
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=HPS_LPA_L3_Approvers.get(1);                    
                    record.Level_4_Approver__c=null;
                    record.Level_5_Approver__c=null;                      
                }  
                if(record.Tier__c == 'Gold'){
                    
                    record.Level_1_Approver__c=null;                    
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=HPS_LPA_L3_Approvers.get(1);                    
                    record.Level_4_Approver__c=HPS_LPA_L4_Approvers.get(1);
                    record.Level_5_Approver__c=null;  
                }  
                if(record.Tier__c == 'Platinum'){   
                    record.Level_1_Approver__c=null; 
                    record.Level_2_Approver__c=HPS_LPA_L2_Approvers.get(1);
                    record.Level_3_Approver__c=HPS_LPA_L3_Approvers.get(1);                    
                    record.Level_4_Approver__c=HPS_LPA_L4_Approvers.get(1);
                    record.Level_5_Approver__c=HPS_LPA_L5_Approvers.get(1); 
                    
                }  
            }
        }
    }
    }
    
    
    
}



trigger AssignLeveleOfApprover on Contract (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        AssignLeveleOfApproverHelper.processApprovers(Trigger.new);
    }
}


public class AssignLeveleOfApproverHelper {
    public static void processApprovers(List<Contract> contracts) {
        // Step 1: Fetch approver IDs for all levels
        Map<String, Map<Integer, Id>> approverGroups = new Map<String, Map<Integer, Id>>();
        approverGroups.put('L1', getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L1_Approvers'));
        approverGroups.put('L2', getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L2_Approvers'));
        approverGroups.put('L3', getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L3_Approvers'));
        approverGroups.put('L4', getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L4_Approvers'));
        approverGroups.put('L5', getAllApproverNames.getUsersFromPublicGroup('HPS_LPA_L5_Approvers'));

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
}



*/
}