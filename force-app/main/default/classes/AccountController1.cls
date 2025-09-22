/**
* @File Name : AccountController1.cls
* @Description :
* @Author :
* @Last Modified By :
* @Last Modified On : May 13, 2025
* @Modification Log :
*==============================================================================
* Ver | Date | Author | Modification
*==============================================================================
* 1.0 | May 13, 2025 |   | Initial Version
**/

public with sharing class AccountController1 {

	@AuraEnabled(cacheable=true)
	public static List<Account> getAccount(){
		return [select ID,Name,Industry from ACCOUNT LIMIT 20];
	}
	
}