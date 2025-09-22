import { LightningElement,track } from 'lwc';
import  getAccountName from '@salesforce/apex/AccountController.getAccountName' ;

export default class Example11 extends LightningElement {
@track accountName;
isVisible=false;
greeting='World';
handleToggle(){
    this.isVisible=!this.isVisible;
}
handleChnage(event){
this.greeting=event.target.value;
}

Items=[
    {id:1, name :'Item1'},
    {id:2, name:'Item2'},
    {id:3, name:'Item3'},
    {id:4, name:'Item4'},
    {id:5, name:'Item5'}
    
];

handleButtonClick(){

    getAccountName({ accountId: '0014x00001KAXjYAAX' })
      .then(result => {
        console.log('Result', result);
        this.accountName=result;
      })
      .catch(error => {
        console.error('Error:', error);
    });

}

}