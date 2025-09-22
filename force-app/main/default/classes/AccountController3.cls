/**
* @File Name : AccountController3.cls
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

public class AccountController3 {
	
	@AuraEnabled
	public static List<Account> getAccounts(){

		return [select Id ,Name,Industry from Account LIMIT 50];

	}
}