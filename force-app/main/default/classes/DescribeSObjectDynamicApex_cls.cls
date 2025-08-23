public with sharing class DescribeSObjectDynamicApex_cls 
{    
    public static void describeRequiredFieldsSObject(String nameObject)
    {    
        Map<String, Schema.SObjectType> mapGlobalDescribe = Schema.getGlobalDescribe();
        system.debug('# mapGlobalDescribe (Schema.getGlobalDescribe()) >>> '+ mapGlobalDescribe);
        
        Schema.SObjectType sObjectType = mapGlobalDescribe.get(nameObject);
        System.debug('# sObjectType (mapGlobalDescribe.get(nameObject)) >>> ' + sObjectType);
        
        Schema.DescribeSObjectResult sObjectTypeDescribeResult = sObjectType.getDescribe(); //Get metadata information about SObject
        System.debug('# sObjectTypeDescribeResult (sObjectType.getDescribe()) >>> ' + sObjectTypeDescribeResult);
        
        Map<String, Schema.SObjectField> mapSObjectFields = sObjectTypeDescribeResult.fields.getMap();
        System.debug('# mapSObjectFields (sObjectTypeDescribeResult.fields.getMap()) >>> ' + mapSObjectFields);
        
        
        List<String> lstRequiredField = new List<String>();
        
        for(String SObjField : mapSObjectFields.keySet()){
        	
            Schema.DescribeFieldResult describeResultField = mapSObjectFields.get(SObjField).getDescribe();

            if(describeResultField.isCreateable() && !describeResultField.isNillable() && !describeResultField.isDefaultedOnCreate()){
                
                lstRequiredField.add(SObjField);
            }
            
        }

		System.debug('The required fields  for SObject: ' +  nameObject + ' are follow: ' + lstRequiredField);        
    }
    
	public static string getSOBjectFieldTypeById(Id recordId, String fieldName)
    {
        return String.valueOf(recordId.getSobjectType().getDescribe().fields.getMap().get(fieldName).getDescribe().getType());
    }
        
    public static Account getObject()
    {
        return [SELECT Id FROM Account LIMIT 1];
    }
    
    public static String[] verificarCampoEditavelOuCriavelObjetoConta(){
        
        Map<String, Schema.SObjectField> mapDescribeFields = Schema.SObjectType.Account.fields.getMap();
        System.debug('# sObjectType (Schema.SObjectType.Account.fields.getMap()) > ' + mapDescribeFields);
        
        String[] listFieldsAccessible = new List<String>();
        
        for(String field : mapDescribeFields.keySet()){
            if(mapDescribeFields.get(field).getDescribe().isCreateable() || mapDescribeFields.get(field).getDescribe().isUpdateable()){
                listFieldsAccessible.add(field);
            }
        }
        
        return listFieldsAccessible;
    }
}