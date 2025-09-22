import { LightningElement ,track, wire} from 'lwc';
import getAccountList from '@salesforce/apex/AccountHelper.getAccountList'; 
export default class IghtningDatatableLWCExample extends LightningElement {
@track columns = [ 
     {
        label: 'Account Name',
        fieldName: 'Name',
        type: 'text',
        sortable: 'true'
    },
    {
        label :'Type',
        fieldName: 'Type',
        type : 'text',
        sortable :'true'
    },

    {
        label : 'Annual Revenue',
        fieldName : 'AnnualRevenue',
        type: 'Currency',
        sortable: 'true'

    }

];
@track error;
@track accList;
@wire(getAccountList)
wiredAccounts({error,data}){

    if(data){ 
        this.accList=data;
    }
    else  if(error){
        this.error=error;

    }
}   



}