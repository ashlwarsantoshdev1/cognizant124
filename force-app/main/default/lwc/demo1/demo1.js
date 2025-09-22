import { LightningElement } from 'lwc';

export default class Demo1 extends LightningElement {

    firstName="Santosh"
    lastName="Ashilwar"
    lastName1="Ashilwar1"
    phoneNo="9370547669"
    salaryAmount=120000.78
    showFlag=false
    currentDate=new Date()
    Account={
        Name :"A",
        Type :"B",
        Rating : "C"

    }
    get MyMethod1(){

        return "Calling Method1"+this.firstName

    }
    get MyMethod2(){
        return "Calling Method2"+this.lastName
    }
    get MyMethod3(){

        return this.MyMethod2
    }
     MyMethod4(){

        alert('You have clicked on button');
    }
    firstNameHandler(event){
        this.firstName=event.target.value;
    }

    lastNameHandler(event){
        this.lastName=event.target.value;
    }

    showData(){
        this.lastName1=this.template.querySelector("lightning-input").value;
    }
}