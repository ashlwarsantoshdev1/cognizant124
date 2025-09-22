/**
* @File Name : ContactController.cls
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

public with sharing class ContactController {
	
	@AuraEnabled(cacheable=true)
	public static list<contact> getContacts(String searchKey)
	{
		String key='%'+searchKey+'%';
		return [Select Name,Email,Phone From contact where Name Like : key order by Name LIMIT 200];
	}
}