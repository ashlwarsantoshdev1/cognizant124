/**
* @File Name : AccountController2.cls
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

public class AccountController2 {
	@AuraEnabled(cacheable=true)
	public static List<Account> getAccounts(){

		return [SELECT ID,Name,Industry from Account];

	}
}