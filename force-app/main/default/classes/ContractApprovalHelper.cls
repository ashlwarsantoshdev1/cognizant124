public class ContractApprovalHelper {
    /**
     * Dynamically assigns 15 approvers across 3 steps for multiple Contracts.
     * @param contractIds - A Set of Contract record IDs to process.
     */
    /*public static void assignApproversAcrossSteps(Set<Id> contractIds) {
        // Fetch Contract records for the given IDs
        List<Contract> contracts = [
            SELECT Id, Tier, LOB__c, Pole__c
            FROM Contract
            WHERE Id IN :contractIds
        ];

        if (contracts.isEmpty()) {
            return; // No Contracts to process
        }

        // Fetch all users based on LOB and Pole for all Contracts
        Map<String, List<User>> approversByLobPole = new Map<String, List<User>>();
        for (User user : [
            SELECT Id, Name, LOB__c, Pole__c
            FROM User
            WHERE LOB__c != null AND Pole__c != null
        ]) {
            String key = user.LOB__c + '__' + user.Pole__c;
            if (!approversByLobPole.containsKey(key)) {
                approversByLobPole.put(key, new List<User>());
            }
            approversByLobPole.get(key).add(user);
        }

        // Prepare approval requests
        List<Approval.ProcessSubmitRequest> approvalRequests = new List<Approval.ProcessSubmitRequest>();
        for (Contract contract : contracts) {
            String key = contract.LOB__c + '__' + contract.Pole__c;

            // Get approvers for this LOB and Pole
            List<User> approvers = approversByLobPole.get(key);
            if (approvers == null || approvers.isEmpty() || approvers.size() < 15) {
                System.debug('Insufficient approvers found for Contract: ' + contract.Id);
                continue; // Skip if less than 15 approvers are available
            }

            // Split approvers into groups of 5 for the 3 steps
            List<Id> step1Approvers = new List<Id>(approvers.subList(0, 5).stream().map(u -> u.Id));
            List<Id> step2Approvers = new List<Id>(approvers.subList(5, 10).stream().map(u -> u.Id));
            List<Id> step3Approvers = new List<Id>(approvers.subList(10, 15).stream().map(u -> u.Id));

            // Submit approval request for the first step
            Approval.ProcessSubmitRequest approvalRequest = new Approval.ProcessSubmitRequest();
            approvalRequest.setComments('Assigning approvers to first step.');
            approvalRequest.setObjectId(contract.Id); // Link the request to the Contract record
            approvalRequest.setNextApproverIds(step1Approvers);

            approvalRequests.add(approvalRequest);

            // Store approvers for subsequent steps
            // These steps would rely on predefined logic within the approval process definition
            contract.Step2Approvers__c = String.join(new List<String>(step2Approvers), ',');
            contract.Step3Approvers__c = String.join(new List<String>(step3Approvers), ',');
        }

        // Submit all approval requests
        if (!approvalRequests.isEmpty()) {
            List<Approval.ProcessResult> results = Approval.process(approvalRequests);
            for (Approval.ProcessResult result : results) {
                if (!result.isSuccess()) {
                    System.debug('Approval process failed for record: ' + result.getInstanceId());
                }
            }
        }
    }

    /**
     * Update the Approver field when a step is approved.
     * @param processInstanceId - The process instance ID of the approved step.
     */
    /*public static void updateApproverField(Id processInstanceId) {
        Approval.ProcessInstanceStep step = [
            SELECT Id, ActorId, ProcessInstance.TargetObjectId
            FROM ProcessInstanceStep
            WHERE ProcessInstanceId = :processInstanceId
            ORDER BY CreatedDate DESC
            LIMIT 1
        ];

        if (step != null) {
            Contract contract = [
                SELECT Id, Approver__c
                FROM Contract
                WHERE Id = :step.ProcessInstance.TargetObjectId
                LIMIT 1
            ];

            if (contract != null) {
                User approver = [SELECT Name FROM User WHERE Id = :step.ActorId LIMIT 1];
                contract.Approver__c = approver.Name;
                update contract;
            }
        }
    }

	trigger ContractTrigger on Contract (after insert, after update) {
    Set<Id> contractIdsForApproval = new Set<Id>();

    for (Contract con : Trigger.new) {
        if (con.Status == 'Ready for Approval' && Trigger.oldMap.get(con.Id).Status != 'Ready for Approval') {
            contractIdsForApproval.add(con.Id);
        }
    }

    if (!contractIdsForApproval.isEmpty()) {
        try {
            ContractApprovalHelper.assignApproversAcrossSteps(contractIdsForApproval);
        } catch (Exception e) {
            System.debug('Error in assigning approvers: ' + e.getMessage());
        }
    }
}

===================================
public class ContractApprovalHelper {
    /**
     * Dynamically assigns approvers to the configured approval process for a Contract.
     * @param contractId - The ID of the Contract record to process.
     */
    /*public static void assignApproversToApprovalProcess(Id contractId) {
        // Fetch the Contract record
        Contract contractRecord = [SELECT Id, Tier, LOB__c, Pole__c FROM Contract WHERE Id = :contractId LIMIT 1];

        // Fetch approvers dynamically based on LOB and Pole
        List<User> approvers = [
            SELECT Id, Name
            FROM User
            WHERE LOB__c = :contractRecord.LOB__c
              AND Pole__c = :contractRecord.Pole__c
              LIMIT 10 // Restrict to 10 approvers
        ];

        // Throw an exception if no approvers found
        if (approvers.isEmpty()) {
            throw new CustomException('No approvers found for the specified LOB and Pole.');
        }

        // Prepare approval process request
        Approval.ProcessSubmitRequest approvalRequest = new Approval.ProcessSubmitRequest();
        approvalRequest.setComments('Dynamically assigning approvers.');
        approvalRequest.setObjectId(contractId); // Link the request to the Contract record
        approvalRequest.setNextApproverIds(new List<Id>(approvers.keySet())); // Dynamically assign approvers

        // Only set approvers but do not submit the record for approval
        Approval.ProcessResult result = Approval.process(approvalRequest);

        // Check if the approval process assignment succeeded
        if (result.isSuccess()) {
            System.debug('Approvers successfully assigned to the approval process.');
        } else {
            throw new CustomException('Failed to assign approvers to the approval process.');
        }
    }

    /**
     * Custom exception class for error handling.
     */
    //public class CustomException extends Exception {}
//}


}