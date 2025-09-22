public class oldCode {
/*

trigger AssignLeveleOfApprover on Contract (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        // Filter contracts with Tier__c not null and Tier__c updated
        List<Contract> filteredContracts = new List<Contract>();
        for (Contract contract : Trigger.new) {
            if (contract.Tier__c != null && 
                (Trigger.isInsert || contract.Tier__c != Trigger.oldMap.get(contract.Id)?.Tier__c)) {
                filteredContracts.add(contract);
            }
        }

        // Process only the filtered contracts
        if (!filteredContracts.isEmpty()) {
            AssignLeveleOfApproverHelper.processApprovers(filteredContracts);
        }
    }
}





trigger AssignLeveleOfApprover on Contract (before insert, before update) {
    if (Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate)) {
        AssignLeveleOfApproverHelper.processApprovers(Trigger.new);
    }
}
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



@isTest 
private class HPS_AddSitesControllerTest {
    @testSetup static void setup() {
        list<Account> listOfHQAccount = new List<Account>();
        Id partnerAccountRecordType = Schema.SObjectType.Account.getRecordTypeInfosByName().get('Partner Account').getRecordTypeId();
        
        for (Integer i=0;i<3;i++) {
            Account accountObj = new Account();
            accountObj.RecordtypeId = partnerAccountRecordType;
            accountObj.name ='the test account'+i;
            accountObj.Type='Distributor';
            accountObj.Status__c='Active';
            accountObj.Billingcity = 'Bucharest';
            accountObj.Hierarchy_Level__c ='HQ';
            accountObj.BillingState = 'any';
            accountObj.BillingPostalCode = '50912';
            accountObj.Record_Locked__c = true;
            accountObj.BillingCountry= 'romania';
            accountObj.BillingStreet = 'Calea Rahovei 266-268, Corp 61, cam 20A, Sector 5';
            accountObj.Site = 'Bucharest - HQ';
            listOfHQAccount.add(accountObj);
        }
        insert listOfHQAccount;
        
        List<Account> listOfSiteAccount=new List<Account>();
        for(Integer i=0;i<listOfHQAccount.size();i++){
            for(Integer j=0;j<2;j++){
                Account accountObj = new Account();
                accountObj.name='the test account'+j;
                accountObj.Recordtypeid=partnerAccountRecordType;
                accountObj.Address_Type__c='Site';
                accountObj.Site='testsite';
                accountObj.Status__c='Active';
                accountObj.Billingcity = 'Bucharest';
                accountObj.BillingState = 'any';
                accountObj.BillingPostalCode = '50912';
                accountObj.BillingCountry= 'romania';
                accountObj.Record_Locked__c = true;
                accountObj.BillingStreet = 'Calea Rahovei 266-268, Corp 61, cam 20A, Sector 5';
                accountObj.Hierarchy_Level__c ='Site';
                accountObj.Website ='test.com';
                accountObj.ParentId = listOfHQAccount[i].Id;
                accountObj.Global_Account_Name__c = listOfHQAccount[i].Name;
                listOfSiteAccount.add(accountObj);
            }
        }
        insert listOfSiteAccount;
        
        
        
        Id contractRecordType = Schema.SObjectType.Contract.getRecordTypeInfosByName().get('MPA Contract').getRecordTypeId();
        list<Contract> listOfContract = new List<Contract>();
        for(Integer i=0;i<listOfHQAccount.size();i++){
            for(Integer j=0;j<2;j++){
                Contract contractObj = new Contract();
                contractObj.Name = 'Test Contract '+j;
                contractObj.AccountId = listOfHQAccount[i].Id;
                contractObj.Status = 'Draft';
                contractObj.CurrencyIsoCode = 'USD';
                contractObj.StartDate = Date.today();
                contractObj.Contract_End_Date__c = Date.today() + 10;
                contractObj.RecordTypeId = contractRecordType;
                listOfContract.add(contractObj);
            }
        }
        insert listOfContract;
        
        HPS_Account_Site__c siteObj = new HPS_Account_Site__c();
        siteObj.Account__c = listOfSiteAccount[0].Id;
        siteObj.Contract__c = listOfContract[0].Id;
        insert siteObj;

        Id contractRecordType1 = Schema.SObjectType.Contract.getRecordTypeInfosByName().get('MPA Contract').getRecordTypeId();
        list<Contract> listOfContract1 = new List<Contract>();
        for(Integer i=0;i<listOfHQAccount.size();i++){
            for(Integer j=0;j<2;j++){
                Contract contractObj = new Contract();
                contractObj.AccountId = listOfHQAccount[i].Id;
                contractObj.Status = 'Draft';
                contractObj.CurrencyIsoCode = 'USD';
                contractObj.StartDate = Date.today();
                contractObj.Contract_End_Date__c = Date.today() + 10;
                contractObj.RecordTypeId = contractRecordType1;
                listOfContract1.add(contractObj);
            }
        }
        insert listOfContract1;
        
        
        //Search Sites based on record type and existing contract already mapped//
        
        List<Account> listOfSiteAccount1=new List<Account>();
        for(Integer j=0;j<3;j++){
                Account accountObj = new Account();
                accountObj.name='sasol'+j;
                accountObj.Recordtypeid=partnerAccountRecordType;
                accountObj.Address_Type__c='Site';
                accountObj.Site='sasol';
                accountObj.Status__c='Active';
                accountObj.Billingcity = 'Bucharest';
                accountObj.BillingState = 'any';
                accountObj.BillingPostalCode = '50912';
                accountObj.BillingCountry= 'romania';
            	accountObj.Record_Locked__c = true;
                accountObj.BillingStreet = 'Calea Rahovei 266-268, Corp 61, cam 20A, Sector 5';
                accountObj.Hierarchy_Level__c ='Site';
                accountObj.Website ='test.com';
                accountObj.Global_Account_Name__c = 'sasol';
                listOfSiteAccount1.add(accountObj);
        }
        insert listOfSiteAccount1;
        
        Id contractRecordType2 = Schema.SObjectType.Contract.getRecordTypeInfosByName().get('MPA Contract').getRecordTypeId();
                
        list<Contract> listOfContract3 = new List<Contract>();
                Contract contractObj1 = new Contract();
        		contractObj1.Name = 'contract sasol';
                contractObj1.AccountId = listOfHQAccount[2].Id;//listOfSiteAccount1[0].Id;
                contractObj1.Status = 'Draft';
                contractObj1.CurrencyIsoCode = 'USD';
                contractObj1.StartDate = Date.today();
                contractObj1.Contract_End_Date__c = Date.today() + 10;
                contractObj1.RecordTypeId = contractRecordType2;
                listOfContract3.add(contractObj1);
        
        insert listOfContract3;
                                                                                                                                     
        list<HPS_Account_Site__c> listOfAccountSites1 = new List<HPS_Account_Site__c>();
        HPS_Account_Site__c sitesList = new HPS_Account_Site__c();
        sitesList.Account__c = listOfSiteAccount1[0].Id;
        sitesList.Contract__c = listOfContract3[0].Id;
        listOfAccountSites1.add(sitesList);
        
        insert listOfAccountSites1;
        
        list<HPS_Account_Site__c> listOfAccountSites2 = new List<HPS_Account_Site__c>();
        HPS_Account_Site__c sitesList1 = new HPS_Account_Site__c();
        sitesList1.Account__c = listOfSiteAccount1[1].Id;
        sitesList1.Contract__c = listOfContract3[0].Id;
        listOfAccountSites2.add(sitesList1);
        
        insert listOfAccountSites2;
        
        list<Contract> listOfSelectedContract = new List<Contract>();
                Contract contractObj2 = new Contract();
        		contractObj2.Name = 'sasol 0';
                contractObj2.AccountId = listOfHQAccount[1].Id;//listOfSiteAccount1[1].Id;
                contractObj2.Status = 'Draft';
                contractObj2.CurrencyIsoCode = 'USD';
                contractObj2.StartDate = Date.today();
                contractObj2.Contract_End_Date__c = Date.today() + 10;
                contractObj2.RecordTypeId = contractRecordType2;
                listOfSelectedContract.add(contractObj2);
        
        insert listOfSelectedContract;
                                                                                                                                     
        list<HPS_Account_Site__c> listOfAccountSites3 = new List<HPS_Account_Site__c>();
        HPS_Account_Site__c sitesList2 = new HPS_Account_Site__c();
        sitesList2.Account__c = listOfSiteAccount1[2].Id;
        sitesList2.Contract__c = listOfSelectedContract[0].Id;
        listOfAccountSites3.add(sitesList2);
        
        insert listOfAccountSites3;
    }
    
    //TestForOnloadSites method on load and to check record type and update
    static testMethod void TestForOnloadSites() {
        List<Account> listOfHQAccount = [Select Id, Name from Account where Hierarchy_Level__c = 'HQ'];
        List<Account> listOfSiteAccount = [Select Id, Name from Account where Hierarchy_Level__c = 'Site' and ParentId =: listOfHQAccount[0].Id];
        List<Contract> listOfOneSitesInContract = [SELECT Id, Name, AccountId,Recordtype.Name, Status FROM Contract where Status = 'Draft' ];
        List<Contract> listOfZeroSitesInContract = [SELECT Id, Name, AccountId,Recordtype.Name, Status FROM Contract where Status = 'Draft' ];
        
        Test.startTest();
        
        ////Contract with no Account Sites mapped
        List<HPS_AddSitesController.InitContractWrapper> InitContractZeroSites = HPS_AddSitesController.onLoadSelectedSites(listOfZeroSitesInContract[1].Id);
        system.assertEquals(0, InitContractZeroSites.size());
        
        //Contract that with one Account Sites mapped 
        List<HPS_AddSitesController.InitContractWrapper> InitContractOneSites = HPS_AddSitesController.onLoadSelectedSites(listOfOneSitesInContract[0].Id);
        system.assertEquals('the test account0', InitContractOneSites[0].accountObj.Name);
        
        //Contract that with one Account Sites mapped 
        String recordTypeName = HPS_AddSitesController.doGetRecordTypeName(listOfOneSitesInContract[0].Id);
        system.assertEquals('MPA Contract', recordTypeName);
        Test.stopTest();
        
    }
    
    //TestForSearchSitesOnRecortType method while search and to check based on record type
    static testMethod void TestForSearchSitesOnRecortType() {
		List<Contract> listOfInActiveContract = [SELECT Id, AccountId, Status FROM Contract where Status = 'Draft'];
        String searchKeyword = 'test';
        String searchKeyword1 = 'sasol';
        List<Contract> listOfSearchAccountSites = [SELECT Id, Name, AccountId, Status,recordtype.Name
                                                 FROM Contract 
                                                 WHERE Status = 'Draft' 
                                                 AND recordtype.Name = 'MPA Contract'];
                
        Test.startTest();
        
        //Sites that is not associated with the contract
        List<HPS_AddSitesController.ContractAccountWrapper> searchNewSites = HPS_AddSitesController.searchNewAccountSites(listOfInActiveContract[0].Id,searchKeyword);
        system.assertEquals(false, searchNewSites[0].isAssociated);
        
        //Sites that is associated with the contract
        List<HPS_AddSitesController.ContractAccountWrapper> searchNewSitesIsAssociated = HPS_AddSitesController.searchNewAccountSites(listOfSearchAccountSites[0].Id,searchKeyword1);
        system.assertEquals(true, searchNewSitesIsAssociated[0].isAssociated);
        
        Test.stopTest();        
    }
    
    //TestForSaveSitesOnContract method on mapped and UnMapped sites to the contract
    static testMethod void TestForSaveSitesOnContract() {
        List<Account> listOfHQAccount = [Select Id, Name from Account where Hierarchy_Level__c = 'HQ'];
        List<Account> listOfSiteAccount = [Select Id, Name from Account where Hierarchy_Level__c = 'Site' and ParentId =: listOfHQAccount[0].Id];
        List<Account> listOfSecondSiteAccount = [Select Id, Name from Account where Hierarchy_Level__c = 'Site' and ParentId =: listOfHQAccount[1].Id];
        List<Contract> listOfContract = [SELECT Id, Name, AccountId, Status FROM Contract Where Name = 'Test Contract 1'];
                
        List<HPS_Account_Site__c> listOfSites = [Select Id, Account__c, Contract__c from HPS_Account_Site__c where Contract__c =: listOfContract[0].Id AND Account__c =: listOfSiteAccount[0].Id];
        system.assertEquals(0, listOfSites.size());
        
        Test.startTest();
        List<String> lstSelectedRecordId=new List<String>();
        lstSelectedRecordId.add(listOfSiteAccount[0].Id);
        lstSelectedRecordId.add(listOfSecondSiteAccount[0].Id);
        List<String> lstNotSelectedRecordId=new List<String>();
        
        HPS_AddSitesController.SelectedAccountSiteWrapper successOnSaveSites = HPS_AddSitesController.saveAccountSites(lstSelectedRecordId, listOfContract[0].Id);
        System.assertEquals(true, successOnSaveSites.isSuccess);
        
        HPS_AddSitesController.SelectedAccountSiteWrapper errorOnSaveSites = HPS_AddSitesController.saveAccountSites(lstNotSelectedRecordId, listOfContract[1].Id);
        System.assertEquals('Cannot Save this Record, as this is associated with another contract', errorOnSaveSites.errorMessage);
        Test.stopTest();
        
        List<HPS_Account_Site__c> listOfSites1 = [Select Id, Account__c, Contract__c from HPS_Account_Site__c where Contract__c =: listOfContract[0].Id AND Account__c =: listOfSiteAccount[0].Id];
        system.assertEquals(1, listOfSites1.size());
    }
    
    //TestForRemoveSitesFromContract method on map/unmap and save the sites to the contract
    static testMethod void TestForRemoveSitesFromContract() {
        
        List<Account> listOfHQAccount = [Select Id, Name from Account where Hierarchy_Level__c = 'HQ'];
        List<Account> listOfSiteAccount = [Select Id, Name,Global_Account_Name__c from Account where Hierarchy_Level__c = 'Site' and Global_Account_Name__c = 'sasol'];
        List<Contract> listOfContract = [SELECT Id, Name, AccountId, Status FROM Contract Where Name = 'sasol 0'];

        List<HPS_Account_Site__c> listOfSelectedSites = [Select Id, Account__c, Contract__c from HPS_Account_Site__c where Contract__c =: listOfContract[0].Id AND Account__c =: listOfSiteAccount[2].Id];
        system.assertEquals(1, listOfSelectedSites.size());
        
        Test.startTest();
        List <String> lstUnSelectedRecordId=new List <String>();
        lstUnSelectedRecordId.add(listOfSiteAccount[2].Id);
        Boolean isDeleted = HPS_AddSitesController.deleteAccountSites(lstUnSelectedRecordId, listOfSelectedSites[0].Id);
        System.assertEquals(false, isDeleted);
        
        HPS_AddSitesController.updateAccountSites(lstUnSelectedRecordId, Null, listOfContract[0].Id);
        HPS_AddSitesController.updateAccountSites(lstUnSelectedRecordId, lstUnSelectedRecordId, listOfContract[0].Id);
        Test.stopTest();
        List<HPS_Account_Site__c> listOfRemovedSites = [Select Id, Account__c, Contract__c from HPS_Account_Site__c where Contract__c =: listOfContract[0].Id AND Account__c =: listOfSiteAccount[2].Id];
        system.assertEquals(0, listOfRemovedSites.size());
        
    }
}

==============
public class AssignLeveleOfApproverHelper {
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();
    private static Map<Id, String> recordTypeCache = new Map<Id, String>();

    public static void processApprovers(List<Contract> contracts) {
        if (contracts.isEmpty()) {
            return; // Exit early if no contracts are provided
        }

        // Step 1: Batch fetch all approver groups
        List<String> groupNames = new List<String>{
            'HPS_LPA_L1_Approvers',
            'HPS_LPA_L2_Approvers',
            'HPS_LPA_L3_Approvers',
            'HPS_LPA_L4_Approvers',
            'HPS_LPA_L5_Approvers'
        };
        Map<String, Map<Integer, Id>> approverGroups = fetchUsersFromPublicGroups(groupNames);

        // Collect unique RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : contracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Query and cache RecordType names
        if (!recordTypeIds.isEmpty()) {
            populateRecordTypeCache(recordTypeIds);
        }

        // Step 4: Process Contracts
        for (Contract contract : contracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);
            if (recordTypeName == null) {
                continue; // Skip processing if RecordType is not found
            }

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

    private static Map<String, Map<Integer, Id>> fetchUsersFromPublicGroups(List<String> groupNames) {
        // Query Groups
        List<Group> groups = [SELECT Id, DeveloperName FROM Group WHERE DeveloperName IN :groupNames];
        Map<Id, String> groupIdToNameMap = new Map<Id, String>();
        for (Group g : groups) {
            groupIdToNameMap.put(g.Id, g.DeveloperName);
        }

        // Query Group Members
        List<GroupMember> groupMembers = [
            SELECT GroupId, UserOrGroupId
            FROM GroupMember
            WHERE GroupId IN :groupIdToNameMap.keySet()
        ];

        // Collect User IDs by Group
        Map<Id, Set<Id>> groupToUserIds = new Map<Id, Set<Id>>();
        for (GroupMember gm : groupMembers) {
            if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                if (!groupToUserIds.containsKey(gm.GroupId)) {
                    groupToUserIds.put(gm.GroupId, new Set<Id>());
                }
                groupToUserIds.get(gm.GroupId).add(gm.UserOrGroupId);
            }
        }

        // Query Users in bulk
        Set<Id> allUserIds = new Set<Id>();
        for (Set<Id> userIds : groupToUserIds.values()) {
            allUserIds.addAll(userIds);
        }

        Map<Id, User> users = new Map<Id, User>([SELECT Id FROM User WHERE Id IN :allUserIds]);

        // Map results back to group names
        Map<String, Map<Integer, Id>> result = new Map<String, Map<Integer, Id>>();
        for (Id groupId : groupToUserIds.keySet()) {
            String groupName = groupIdToNameMap.get(groupId);
            Map<Integer, Id> userMap = new Map<Integer, Id>();
            Integer count = 1;
            for (Id userId : groupToUserIds.get(groupId)) {
                if (users.containsKey(userId)) {
                    userMap.put(count++, userId);
                }
            }
            result.put(groupName, userMap);
        }

        return result;
    }

    private static void populateRecordTypeCache(Set<Id> recordTypeIds) {
        // Fetch only missing RecordTypes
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
}


public class AssignLeveleOfApproverHelper {
    // Static cache to store queried group members to reuse within the same transaction
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();
	private static Map<Id, String> recordTypeCache = new Map<Id, String>();
    public static void processApprovers(List<Contract> contracts) {
        // Step 1: Fetch approver IDs for all levels (leveraging the optimized method)
        Map<String, Map<Integer, Id>> approverGroups = new Map<String, Map<Integer, Id>>();
        approverGroups.put('L1', getUsersFromPublicGroup('HPS_LPA_L1_Approvers'));
        approverGroups.put('L2', getUsersFromPublicGroup('HPS_LPA_L2_Approvers'));
        approverGroups.put('L3', getUsersFromPublicGroup('HPS_LPA_L3_Approvers'));
        approverGroups.put('L4', getUsersFromPublicGroup('HPS_LPA_L4_Approvers'));
        approverGroups.put('L5', getUsersFromPublicGroup('HPS_LPA_L5_Approvers'));

        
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
        // Step 4: Process Contracts
        for (Contract contract : contracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);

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
}




newwwwwwwwwwwwwwwwwwwwwwwwwww
public class AssignLeveleOfApproverHelper {
    // Static cache to store queried group members
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();
    private static Map<Id, String> recordTypeCache = new Map<Id, String>();

    public static void processApprovers(List<Contract> contracts) {
        if (contracts.isEmpty()) {
            return; // Exit early if no contracts are provided
        }

        // Step 1: Fetch approver IDs for all levels
        Map<String, Map<Integer, Id>> approverGroups = new Map<String, Map<Integer, Id>> {
            'L1' => getUsersFromPublicGroup('HPS_LPA_L1_Approvers'),
            'L2' => getUsersFromPublicGroup('HPS_LPA_L2_Approvers'),
            'L3' => getUsersFromPublicGroup('HPS_LPA_L3_Approvers'),
            'L4' => getUsersFromPublicGroup('HPS_LPA_L4_Approvers'),
            'L5' => getUsersFromPublicGroup('HPS_LPA_L5_Approvers')
        };

        // Collect unique RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : contracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Query and cache RecordType names
        if (!recordTypeIds.isEmpty()) {
            populateRecordTypeCache(recordTypeIds);
        }

        // Step 4: Process Contracts
        for (Contract contract : contracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);
            if (recordTypeName == null) {
                continue; // Skip processing if RecordType is not found
            }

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
        // Check cache first
        if (groupUserCache.containsKey(groupName)) {
            return groupUserCache.get(groupName);
        }

        // Query Group
        Group group1 = [SELECT Id FROM Group WHERE DeveloperName = :groupName LIMIT 1];
        if (group1 == null) {
            return new Map<Integer, Id>(); // Return empty map if group not found
        }

        // Query Group Members
        List<GroupMember> groupMembers = [
            SELECT UserOrGroupId
            FROM GroupMember
            WHERE GroupId = :group1.Id
        ];

        // Collect User IDs
        Set<Id> userIds = new Set<Id>();
        for (GroupMember gm : groupMembers) {
            if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                userIds.add(gm.UserOrGroupId);
            }
        }

        // Query Users
        Map<Id, User> userMapById = new Map<Id, User>(
            [SELECT Id FROM User WHERE Id IN :userIds]
        );

        // Create result map
        Map<Integer, Id> userMap = new Map<Integer, Id>();
        Integer count = 1;
        for (Id userId : userIds) {
            if (userMapById.containsKey(userId)) {
                userMap.put(count++, userId);
            }
        }

        // Cache the results
        groupUserCache.put(groupName, userMap);
        return userMap;
    }

    private static void populateRecordTypeCache(Set<Id> recordTypeIds) {
        // Fetch only missing RecordTypes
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
}
-------------------------------------------
public class AssignLeveleOfApproverHelper {
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();
    private static Map<Id, String> recordTypeCache = new Map<Id, String>();

    public static void processApprovers(List<Contract> contracts) {
        if (contracts.isEmpty()) {
            return; // Exit early if no contracts are provided
        }

        // Step 1: Batch fetch all approver groups
        List<String> groupNames = new List<String>{
            'HPS_LPA_L1_Approvers',
            'HPS_LPA_L2_Approvers',
            'HPS_LPA_L3_Approvers',
            'HPS_LPA_L4_Approvers',
            'HPS_LPA_L5_Approvers'
        };
        Map<String, Map<Integer, Id>> approverGroups = fetchUsersFromPublicGroups(groupNames);

        // Collect unique RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : contracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Query and cache RecordType names
        if (!recordTypeIds.isEmpty()) {
            populateRecordTypeCache(recordTypeIds);
        }

        // Step 4: Process Contracts
        for (Contract contract : contracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);
            if (recordTypeName == null) {
                continue; // Skip processing if RecordType is not found
            }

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

    private static Map<String, Map<Integer, Id>> fetchUsersFromPublicGroups(List<String> groupNames) {
        // Query Groups
        List<Group> groups = [SELECT Id, DeveloperName FROM Group WHERE DeveloperName IN :groupNames];
        Map<Id, String> groupIdToNameMap = new Map<Id, String>();
        for (Group g : groups) {
            groupIdToNameMap.put(g.Id, g.DeveloperName);
        }

        // Query Group Members
        List<GroupMember> groupMembers = [
            SELECT GroupId, UserOrGroupId
            FROM GroupMember
            WHERE GroupId IN :groupIdToNameMap.keySet()
        ];

        // Collect User IDs by Group
        Map<Id, Set<Id>> groupToUserIds = new Map<Id, Set<Id>>();
        for (GroupMember gm : groupMembers) {
            if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                if (!groupToUserIds.containsKey(gm.GroupId)) {
                    groupToUserIds.put(gm.GroupId, new Set<Id>());
                }
                groupToUserIds.get(gm.GroupId).add(gm.UserOrGroupId);
            }
        }

        // Query Users in bulk
        Set<Id> allUserIds = new Set<Id>();
        for (Set<Id> userIds : groupToUserIds.values()) {
            allUserIds.addAll(userIds);
        }

        Map<Id, User> users = new Map<Id, User>([SELECT Id FROM User WHERE Id IN :allUserIds]);

        // Map results back to group names
        Map<String, Map<Integer, Id>> result = new Map<String, Map<Integer, Id>>();
        for (Id groupId : groupToUserIds.keySet()) {
            String groupName = groupIdToNameMap.get(groupId);
            Map<Integer, Id> userMap = new Map<Integer, Id>();
            Integer count = 1;
            for (Id userId : groupToUserIds.get(groupId)) {
                if (users.containsKey(userId)) {
                    userMap.put(count++, userId);
                }
            }
            result.put(groupName, userMap);
        }

        return result;
    }

    private static void populateRecordTypeCache(Set<Id> recordTypeIds) {
        // Fetch only missing RecordTypes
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
}

System.DmlException: Insert failed. First exception on row 0; first error: CANNOT_EXECUTE_FLOW_TRIGGER, We can't save this record because the &ldquo;HPS Contract After Insert/Update&rdquo; process failed. Give your Salesforce admin these details. This error occurred when the flow tried to update records: LIMIT_EXCEEDED: System.LimitException: Too many SOQL queries: 101. You can look up ExceptionCode values in the SOAP API Developer Guide.: Too many SOQL queries: 101. You can look up ExceptionCode values in the SOAP API Developer Guide.: []



public class AssignLeveleOfApproverHelper {
    // Cache to store queried data for the transaction
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();
    private static Map<Id, String> recordTypeCache = new Map<Id, String>();

    public static void processApprovers(List<Contract> contracts) {
        if (contracts.isEmpty()) {
            return; // Exit early if no contracts are provided
        }

        // Filter out contracts with null Tier__c
        List<Contract> filteredContracts = new List<Contract>();
        for (Contract contract : contracts) {
            if (contract.Tier__c != null) {
                filteredContracts.add(contract);
            }
        }

        if (filteredContracts.isEmpty()) {
            return; // No processing needed if no contracts have Tier__c
        }

        // Step 1: Batch fetch all approver groups
        List<String> groupNames = new List<String>{
            'HPS_LPA_L1_Approvers',
            'HPS_LPA_L2_Approvers',
            'HPS_LPA_L3_Approvers',
            'HPS_LPA_L4_Approvers',
            'HPS_LPA_L5_Approvers'
        };
        Map<String, Map<Integer, Id>> approverGroups = fetchUsersFromPublicGroups(groupNames);

        // Collect unique RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : filteredContracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Query and cache RecordType names
        if (!recordTypeIds.isEmpty()) {
            populateRecordTypeCache(recordTypeIds);
        }

        // Step 4: Process Contracts
        for (Contract contract : filteredContracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);
            if (recordTypeName == null) {
                continue; // Skip processing if RecordType is not found
            }

            if (recordTypeName == 'LPA Contract') {
                assignApproversForLPA(contract, approverGroups);
            } else if (recordTypeName == 'MPA Contract') {
                assignApproversForMPA(contract, approverGroups);
            }
        }
    }

    private static Map<String, Map<Integer, Id>> fetchUsersFromPublicGroups(List<String> groupNames) {
        if (!groupUserCache.isEmpty()) {
            return groupUserCache; // Reuse cached data
        }

        // Original group and user fetching logic remains the same
        // ...

        // Cache the result for reuse
        groupUserCache = result;
        return result;
    }























----------------------------------
public class AssignLeveleOfApproverHelper {
    // Cache to store queried data for the transaction
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();
    private static Map<Id, String> recordTypeCache = new Map<Id, String>();

    public static void processApprovers(List<Contract> contracts) {
        if (contracts.isEmpty()) {
            return; // Exit early if no contracts are provided
        }

        // Filter out contracts with null Tier__c
        List<Contract> filteredContracts = new List<Contract>();
        for (Contract contract : contracts) {
            if (contract.Tier__c != null && contract.Tier__c.isChanged()) { // Ensure Tier__c is updated
                filteredContracts.add(contract);
            }
        }

        if (filteredContracts.isEmpty()) {
            return; // No processing needed if no contracts have Tier__c updated
        }

        // Step 1: Batch fetch all approver groups
        List<String> groupNames = new List<String>{
            'HPS_LPA_L1_Approvers',
            'HPS_LPA_L2_Approvers',
            'HPS_LPA_L3_Approvers',
            'HPS_LPA_L4_Approvers',
            'HPS_LPA_L5_Approvers'
        };
        Map<String, Map<Integer, Id>> approverGroups = fetchUsersFromPublicGroups(groupNames);

        // Collect unique RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : filteredContracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Query and cache RecordType names
        if (!recordTypeIds.isEmpty()) {
            populateRecordTypeCache(recordTypeIds);
        }

        // Step 4: Process Contracts
        for (Contract contract : filteredContracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);
            if (recordTypeName == null) {
                continue; // Skip processing if RecordType is not found
            }

            if (recordTypeName == 'LPA Contract') {
                assignApproversForLPA(contract, approverGroups);
            } else if (recordTypeName == 'MPA Contract') {
                assignApproversForMPA(contract, approverGroups);
            }
        }
    }

    private static Map<String, Map<Integer, Id>> fetchUsersFromPublicGroups(List<String> groupNames) {
        if (!groupUserCache.isEmpty()) {
            return groupUserCache; // Reuse cached data
        }

        // Query Groups
        List<Group> groups = [SELECT Id, DeveloperName FROM Group WHERE DeveloperName IN :groupNames];
        Map<Id, String> groupIdToNameMap = new Map<Id, String>();
        for (Group g : groups) {
            groupIdToNameMap.put(g.Id, g.DeveloperName);
        }

        // Query Group Members
        List<GroupMember> groupMembers = [
            SELECT GroupId, UserOrGroupId
            FROM GroupMember
            WHERE GroupId IN :groupIdToNameMap.keySet()
        ];

        // Collect User IDs by Group
        Map<Id, Set<Id>> groupToUserIds = new Map<Id, Set<Id>>();
        for (GroupMember gm : groupMembers) {
            if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                if (!groupToUserIds.containsKey(gm.GroupId)) {
                    groupToUserIds.put(gm.GroupId, new Set<Id>());
                }
                groupToUserIds.get(gm.GroupId).add(gm.UserOrGroupId);
            }
        }

        // Query Users in bulk
        Set<Id> allUserIds = new Set<Id>();
        for (Set<Id> userIds : groupToUserIds.values()) {
            allUserIds.addAll(userIds);
        }

        Map<Id, User> users = new Map<Id, User>([SELECT Id FROM User WHERE Id IN :allUserIds]);

        // Map results back to group names
        Map<String, Map<Integer, Id>> result = new Map<String, Map<Integer, Id>>();
        for (Id groupId : groupToUserIds.keySet()) {
            String groupName = groupIdToNameMap.get(groupId);
            Map<Integer, Id> userMap = new Map<Integer, Id>();
            Integer count = 1;
            for (Id userId : groupToUserIds.get(groupId)) {
                if (users.containsKey(userId)) {
                    userMap.put(count++, userId);
                }
            }
            result.put(groupName, userMap);
        }

        // Cache the result for reuse
        groupUserCache = result;
        return result;
    }

    private static void populateRecordTypeCache(Set<Id> recordTypeIds) {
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
                contract.Level_4_Approver__c = approverGroups.get


-----------------------------------

    private static void populateRecordTypeCache(Set<Id> recordTypeIds) {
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

    private static void assignApproversForLPA(Contract contract, Map<String, Map<Integer, Id>> approverGroups) {
        // Implementation remains the same
    }

    private static void assignApproversForMPA(Contract contract, Map<String, Map<Integer, Id>> approverGroups) {
        // Implementation remains the same
    }
}
















--------------
public class AssignLeveleOfApproverHelper {
    // Cache to store queried data for the transaction
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();
    private static Map<Id, String> recordTypeCache = new Map<Id, String>();

    public static void processApprovers(List<Contract> contracts) {
        if (contracts.isEmpty()) {
            return; // Exit early if no contracts are provided
        }

        // Filter out contracts with null Tier__c
        List<Contract> filteredContracts = new List<Contract>();
        for (Contract contract : contracts) {
            if (contract.Tier__c != null && contract.Tier__c.isChanged()) { // Ensure Tier__c is updated
                filteredContracts.add(contract);
            }
        }

        if (filteredContracts.isEmpty()) {
            return; // No processing needed if no contracts have Tier__c updated
        }

        // Step 1: Batch fetch all approver groups
        List<String> groupNames = new List<String>{
            'HPS_LPA_L1_Approvers',
            'HPS_LPA_L2_Approvers',
            'HPS_LPA_L3_Approvers',
            'HPS_LPA_L4_Approvers',
            'HPS_LPA_L5_Approvers'
        };
        Map<String, Map<Integer, Id>> approverGroups = fetchUsersFromPublicGroups(groupNames);

        // Collect unique RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : filteredContracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Query and cache RecordType names
        if (!recordTypeIds.isEmpty()) {
            populateRecordTypeCache(recordTypeIds);
        }

        // Step 4: Process Contracts
        for (Contract contract : filteredContracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);
            if (recordTypeName == null) {
                continue; // Skip processing if RecordType is not found
            }

            if (recordTypeName == 'LPA Contract') {
                assignApproversForLPA(contract, approverGroups);
            } else if (recordTypeName == 'MPA Contract') {
                assignApproversForMPA(contract, approverGroups);
            }
        }
    }

    private static Map<String, Map<Integer, Id>> fetchUsersFromPublicGroups(List<String> groupNames) {
        if (!groupUserCache.isEmpty()) {
            return groupUserCache; // Reuse cached data
        }

        // Query Groups
        List<Group> groups = [SELECT Id, DeveloperName FROM Group WHERE DeveloperName IN :groupNames];
        Map<Id, String> groupIdToNameMap = new Map<Id, String>();
        for (Group g : groups) {
            groupIdToNameMap.put(g.Id, g.DeveloperName);
        }

        // Query Group Members
        List<GroupMember> groupMembers = [
            SELECT GroupId, UserOrGroupId
            FROM GroupMember
            WHERE GroupId IN :groupIdToNameMap.keySet()
        ];

        // Collect User IDs by Group
        Map<Id, Set<Id>> groupToUserIds = new Map<Id, Set<Id>>();
        for (GroupMember gm : groupMembers) {
            if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                if (!groupToUserIds.containsKey(gm.GroupId)) {
                    groupToUserIds.put(gm.GroupId, new Set<Id>());
                }
                groupToUserIds.get(gm.GroupId).add(gm.UserOrGroupId);
            }
        }

        // Query Users in bulk
        Set<Id> allUserIds = new Set<Id>();
        for (Set<Id> userIds : groupToUserIds.values()) {
            allUserIds.addAll(userIds);
        }

        Map<Id, User> users = new Map<Id, User>([SELECT Id FROM User WHERE Id IN :allUserIds]);

        // Map results back to group names
        Map<String, Map<Integer, Id>> result = new Map<String, Map<Integer, Id>>();
        for (Id groupId : groupToUserIds.keySet()) {
            String groupName = groupIdToNameMap.get(groupId);
            Map<Integer, Id> userMap = new Map<Integer, Id>();
            Integer count = 1;
            for (Id userId : groupToUserIds.get(groupId)) {
                if (users.containsKey(userId)) {
                    userMap.put(count++, userId);
                }
            }
            result.put(groupName, userMap);
        }

        // Cache the result for reuse
        groupUserCache = result;
        return result;
    }

    private static void populateRecordTypeCache(Set<Id> recordTypeIds) {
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
                contract.Level_4_Approver__c = approverGroups.get

*/
    
    
    
    
    
    
    
    /*
public class AssignLeveleOfApproverHelper {
    private static Map<String, Map<Integer, Id>> groupUserCache = new Map<String, Map<Integer, Id>>();
    private static Map<Id, String> recordTypeCache = new Map<Id, String>();

    public static void processApprovers(List<Contract> contracts) {
        if (contracts.isEmpty()) {
            return; // Exit early if no contracts are provided
        }

        // Step 1: Batch fetch all approver groups
        List<String> groupNames = new List<String>{
            'HPS_LPA_L1_Approvers',
            'HPS_LPA_L2_Approvers',
            'HPS_LPA_L3_Approvers',
            'HPS_LPA_L4_Approvers',
            'HPS_LPA_L5_Approvers'
        };
        Map<String, Map<Integer, Id>> approverGroups = fetchUsersFromPublicGroups(groupNames);

        // Collect unique RecordType IDs from Contracts
        Set<Id> recordTypeIds = new Set<Id>();
        for (Contract contract : contracts) {
            if (contract.RecordTypeId != null) {
                recordTypeIds.add(contract.RecordTypeId);
            }
        }

        // Query and cache RecordType names
        if (!recordTypeIds.isEmpty()) {
            populateRecordTypeCache(recordTypeIds);
        }

        // Step 4: Process Contracts
        for (Contract contract : contracts) {
            String recordTypeName = recordTypeCache.get(contract.RecordTypeId);
            if (recordTypeName == null) {
                continue; // Skip processing if RecordType is not found
            }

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

    private static Map<String, Map<Integer, Id>> fetchUsersFromPublicGroups(List<String> groupNames) {
        // Query Groups
        List<Group> groups = [SELECT Id, DeveloperName FROM Group WHERE DeveloperName IN :groupNames];
        Map<Id, String> groupIdToNameMap = new Map<Id, String>();
        for (Group g : groups) {
            groupIdToNameMap.put(g.Id, g.DeveloperName);
        }

        // Query Group Members
        List<GroupMember> groupMembers = [
            SELECT GroupId, UserOrGroupId
            FROM GroupMember
            WHERE GroupId IN :groupIdToNameMap.keySet()
        ];

        // Collect User IDs by Group
        Map<Id, Set<Id>> groupToUserIds = new Map<Id, Set<Id>>();
        for (GroupMember gm : groupMembers) {
            if (gm.UserOrGroupId.getSObjectType() == User.sObjectType) {
                if (!groupToUserIds.containsKey(gm.GroupId)) {
                    groupToUserIds.put(gm.GroupId, new Set<Id>());
                }
                groupToUserIds.get(gm.GroupId).add(gm.UserOrGroupId);
            }
        }

        // Query Users in bulk
        Set<Id> allUserIds = new Set<Id>();
        for (Set<Id> userIds : groupToUserIds.values()) {
            allUserIds.addAll(userIds);
        }

        Map<Id, User> users = new Map<Id, User>([SELECT Id FROM User WHERE Id IN :allUserIds]);

        // Map results back to group names
        Map<String, Map<Integer, Id>> result = new Map<String, Map<Integer, Id>>();
        for (Id groupId : groupToUserIds.keySet()) {
            String groupName = groupIdToNameMap.get(groupId);
            Map<Integer, Id> userMap = new Map<Integer, Id>();
            Integer count = 1;
            for (Id userId : groupToUserIds.get(groupId)) {
                if (users.containsKey(userId)) {
                    userMap.put(count++, userId);
                }
            }
            result.put(groupName, userMap);
        }

        return result;
    }

    private static void populateRecordTypeCache(Set<Id> recordTypeIds) {
        // Fetch only missing RecordTypes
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
}





recordTypeName
Tier__c 
Pole__c
Product_LOB_s__c


Operations	( Role,UserName )
Finance ( Role,UserName )
Contract ( Role,UserName )

Create a Flow for below
1.There is group L1_Group
2.Fetch User randomly from this public group and assign it to L1 Field on contract object
ChatGPT said:
ChatGPT
To create a Flow that fetches a user randomly from a public group (L1_Group) and assigns it to the L1_Field__c on the Contract object, follow these steps:

Steps to Create the Flow
1. Create a New Flow
Go to Setup > Flows.
Click New Flow.
Select Record-Triggered Flow and click Create.
Set Object to Contract.
Configure the trigger:
Trigger the Flow on create or update.
Conditions: None (or specify conditions like Tier__c not null).
Click Done.
2. Fetch Users in L1_Group
Drag an Action element onto the canvas.
Search for Get Records.
Configure:
Object: Group
Condition: DeveloperName = 'L1_Group'
How Many Records to Store: Only the first record.
Save this step as Get L1_Group.
3. Fetch Users in Group
Drag another Action element onto the canvas.
Search for Get Records.
Configure:
Object: GroupMember
Condition: GroupId = {!Get_L1_Group.Id}
How Many Records to Store: All records.
Save this step as Get Group Members.
4. Randomly Select a User
Since Flows cannot handle randomness natively, you need to use a screen component or Apex action. For simplicity:

Create a Custom Apex Action:

apex
Copy code
public class GetRandomUserFromGroup {
    @InvocableMethod
    public static List<Id> getRandomUser(List<Id> userIds) {
        if (userIds == null || userIds.isEmpty()) {
            return new List<Id>();
        }
        Integer randomIndex = Math.mod(Crypto.getRandomInteger(), userIds.size());
        return new List<Id>{userIds[randomIndex]};
    }
}
Add Apex Action:

Drag an Action element to the canvas.
Search for the custom Apex action GetRandomUserFromGroup.
Input: Pass UserOrGroupId from Get Group Members.
Output: Store the returned value as RandomUserId.
5. Update the Contract
Drag an Update Records element onto the canvas.
Configure:
Object: Contract
Filter: Id = {!$Record.Id}
Fields to Update:
Set L1_Field__c = {!RandomUserId}.
6. Save and Activate the Flow
Save the Flow as Assign Random L1 Approver.
Click Activate.
Explanation
The Flow queries the group (L1_Group) and fetches all GroupMember records.
A random user is selected using a custom Apex action (GetRandomUserFromGroup).
The selected user is assigned to the L1_Field__c of the Contract record.
Let me know if you need help implementing any part of this!
*/
}